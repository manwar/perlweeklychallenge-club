#!/usr/bin/perl

use v5.26;
use Test2::V0 -no_srand;
use Test2::Tools::Subtest 'subtest_streamed';
use Getopt::Long;
use JSON ();
use File::Basename 'dirname';
use constant EXMP => dirname(__FILE__) . '/../../examples/json/ch-1.json';
use autodie 'open';
use experimental 'signatures';

use File::Temp qw(tempdir tempfile);
use IPC::Run 'run';
use Math::Prime::Util 'is_square';
use List::Gather;

use constant MODEL => File::Basename::dirname(__FILE__) .
    '/longest_path.mod';


### Options and Arguments

my ($tests, $examples, $verbose);
GetOptions(
    'examples!' => \$examples,
    'tests!'    => \$tests,
    'verbose!'  => \$verbose,
) or usage();

run_tests($examples, $tests);	# tests do not return

usage() unless @ARGV == 1;

sub usage {
    die <<~EOS;
    $0 - Hamiltonian cycle

    usage: $0 [-examples] [-tests] [N]

    -examples
        run the examples from the challenge
     
    -tests
        run some tests

    N
        a positive integer

    EOS
}


### Input and Output

say "(@{[hamiltonian_cycle(shift)]})";


### Implementation
#
# For details see:
# https://github.sommrey.de/the-bears-den/2026/12/04/ch-382.html#task-1

sub hamiltonian_cycle ($n) {
    my $selected = 1;
    my $cleaved = $n + 1;
    my $start = 0;
    my $end = $n + 2;
    my $size = $n + 3;

    my $tempdir = tempdir('glpsol_XXXXXX', CLEANUP => 1, TMPDIR => 1);
    my ($gfh, $graph) = tempfile('graph_XXXX', DIR => $tempdir,
        SUFFIX => '.dat');

    printf {$gfh} "param n := %d;\n", $size;
    print {$gfh} "set E :=\n";
    for my $v1 (1 .. $n - 1) {
        for my $v2 ($v1 + 1 .. $n) {
            if (is_square($v1 + $v2)) {
                printf {$gfh} "(%d,%d)\n", $v1, $v2;
                printf {$gfh} "(%d,%d)\n", $v2, $v1;
                if ($v1 == $selected) {
                    printf {$gfh} "(%d,%d)\n", $cleaved, $v2;
                    printf {$gfh} "(%d,%d)\n", $v2, $cleaved;
                }
            }
        }
    }
    printf {$gfh} "(%d,%d)\n", $start, $selected;
    printf {$gfh} "(%d,%d)\n", $cleaved,  $end;
    print {$gfh} ";\n";
    print {$gfh} "end;\n";
    close $gfh;

    my (undef, $solution) = tempfile('solution_XXXX',
        DIR => $tempdir, SUFFIX => '.txt', OPEN => 0);
    run ['glpsol', '--model', MODEL, '--data', $graph, '--output', $solution] 
        or die "glpsol failed";

    my @successor;
    open my $sfh, '<', $solution;
    while(<$sfh>) {
        /^Status: ++(.++)$/ and $1 ne 'INTEGER OPTIMAL' and
            die "fatal error";
        /^Objective: ++LongestPath = (\d++) / and $1 != $size and
            return ();
        /^ *+\d++ ++y\[(\d++),(\d++)\] ++\* ++1 / and $successor[$1] = $2;
    }
    close $sfh;

    gather {
        for (my $v = $selected; $v != $cleaved; $v = $successor[$v]) {
            take $v;
        }
    };
}


### Examples and Tests

sub run_tests ($examples, $tests) {
    use Data::Dump 'pp';
    local $ENV{TABLE_TERM_SIZE} = 74;
    return unless $examples || $tests;

    state sub fa {
        [join ', ', map(pp($_), @_)];
    }

    state sub run_example ($args, $expected, $name) {
        my $result = [hamiltonian_cycle(@$args)];
        my $todo = todo "multiple solutions";

        is $result, $expected,
            "$name: (@{fa(@$args)}) -> @{fa(@$expected)}";
    }

    plan 2;
    my $exmp = do {
        use autodie 'open';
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
        plan 1;
        pass 'no tests';
    }) : pass 'skip tests';

    exit;
}
