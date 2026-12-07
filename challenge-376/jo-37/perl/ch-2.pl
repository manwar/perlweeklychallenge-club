#!/usr/bin/perl

use v5.26;
use Test2::V0 -no_srand;
use Test2::Tools::Subtest 'subtest_streamed';
use Getopt::Long;
use JSON ();
use File::Basename ();
use constant EXMP => File::Basename::dirname(__FILE__) . 
    '/../../examples/json/ch-2.json';
use experimental 'signatures';

use Mojo::DOM;
use List::MoreUtils 'upper_bound';
use List::UtilsBy qw(uniq_by rev_nsort_by);

### Options and Arguments

my ($tests, $examples, $verbose);
GetOptions(
    'examples!' => \$examples,
    'tests!'    => \$tests,
    'verbose!'  => \$verbose,
) or usage();

run_tests($examples, $tests);	# tests do not return

usage() unless @ARGV;

sub usage {
    die <<~EOS;
    $0 - doubled words

    usage: $0 [-examples] [-tests] [STR]

    -examples
        run the examples from the challenge
     
    -tests
        run some tests

    STR
        a string

    EOS
}


### Input and Output

say mark_dupl(shift);


### Implementation
#
# For details see:
# https://github.sommrey.de/the-bears-den/2026/12/11/ch-376.html#task-2

# Create DOM from input string,
# identify duplicate words' start and end position inside node contents,
# apply marks to text nodes and
# restrict the output to marked lines
sub mark_dupl ($str) {
    my $dom = Mojo::DOM->new($str);
    my $content = '';
    my @refs;
    walk($dom, \$content, \@refs);
    identify($content, \@refs);
    apply(\@refs);

    pick($dom);
}

# Produce the text content from the DOM tree,
# record the contributing nodes and
# the corresponding offset within the text.
sub walk ($node, $content, $refs) {
    if ($node->type =~ /text|raw|cdata/) {
        push @$refs, [length $$content, $node];
        $$content .= $node->content;
    }
    __SUB__->($_, $content, $refs) for $node->child_nodes->each;
}

# Identify start and end positions of duplicate subsequent words
# and store these with the corresponding DOM nodes.
sub identify ($content, $refs) {
    while ($content =~ /\b(\w++)(?=\s++(\1)\b)/gsi) {
        mark($_, 0, $refs) for @-[1, 2];
        mark($_, 1, $refs) for @+[1, 2];
    }
}

# Find the DOM node a string position belongs to using a binary search.
# For end positions, find the preceding char's node.
# Collect position and type with node.
sub mark ($pos, $type, $refs) {
    my $idx = (upper_bound {$_->[0] <=> ($pos - $type)} @$refs) - 1;
    push $refs->[$idx][2]->@*, [$pos, $type];
}

# Apply unique marks in reverse order to all respective nodes.
sub apply ($refs) {
    state $m = [qw([ ])];
    for my $ref (@$refs) {
        my ($start, $node, $marks) = @$ref;
        next unless $marks;
        my $str = $node->content;
        for my $mark (rev_nsort_by {$_->[0]} uniq_by {$_->[0]} @$marks) {
            my ($pos, $type) = @$mark;
            substr($str, $pos - $start, 0) = $m->[$type];
        }
        $node->content($str);
    }
}

# pick lines containing [ or ], except from <![CDATA[ or ]]>
sub pick ($dom) {
    join "\n", $dom->to_string =~ m{
        ^
        .*?
        (?:
            \[
            (?<!<!\[(?=CDATA\[))
            (?<!<!\[CDATA\[)
            |
            \]
            (?!\]>)
            (?<!\]\](?=>))
        )
        .*+
        $
    }xmg;
}


### Examples and Tests

sub run_tests ($examples, $tests) {
    use Data::Dump 'pp';
    return unless $examples || $tests;

    state sub fa {
        [join ', ', map(pp($_), @_)];
    }

    state sub run_example ($args, $expected, $name) {
        my $result = mark_dupl(@$args);

        is $result, Mojo::DOM->new($expected->[0])->to_string,
            "$name: (@{fa(@$args)}) -> @{fa(@$expected)}";
    }

    plan 2;
    my $exmp = do {
        use autodie;
        local $/;
        open my $xfh, '<', EXMP;
        my $ex = JSON->new->utf8->boolean_values(0, 1)->decode(<$xfh>);
        close $xfh;
        $ex; 
    };

    $examples ? subtest_streamed($exmp->{challenge}{name} => sub {
        plan scalar $exmp->{examples}->@*;
        run_example $_->{in}, $_->{out}, $_->{name}
            for $exmp->{examples}->@*;
    }) : pass 'skip examples';

    $tests ? subtest_streamed(tests => sub {
        plan 2;
        my $in = <<~'EOS';
        <!DOCTYPE xhtml>
        <html lang="en-US">
            <body>
                aaa&nbsp;AAA
                AaA
                &#66;b<i>B</i>
                <div>
                    <!--
                    CcC cCc
                    -->
                </div>
                <b>b</b>Bb
                <![CDATA[
                &#68;d<i>D</i>
                <i>D</i>dD
                <!-- EeE eEe -->
                ]]>
                <div text="FfF fFf">
                    GgG gGg<b>G</b>
                </div>
                hHh<!-- !!! -->HhH
                cdata CDATA
            </body>
        </html>
        EOS
        my $out = <<~'EOS';
                [aaa]&nbsp;[AAA]
                [AaA]
                [Bb<i>B]</i>
                <b>[b</b>Bb]
                <!-- [EeE] [eEe] -->
                [cdata] [CDATA]
        EOS
        chomp $out;
        run_example([$in], [$out], 'parse tree');
        run_example(['W<![CDATA[or]]>d &#87;or&#100;'],
            ['[W<![CDATA[or]]>d] [Word]'], 'split content');
    }) : pass 'skip tests';

    exit;
}
