#!/usr/bin/perl

use v5.26;
use Test2::V0 qw(!float -no_srand);
use Test2::Tools::Subtest 'subtest_streamed';
use Getopt::Long;
use JSON ();
use File::Basename ();
use constant EXMP => File::Basename::dirname(__FILE__) . 
    '/../../examples/json/ch-1.json';
use experimental 'signatures';

use PDL;
use PDL::NiceSlice;
use PDL::Char;
use Math::Prime::Util 'todigits';
use constant WORDS =>
        qw(zero one two three four five six seven eight nine);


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
    $0 - odd letters

    usage: $0 [-examples] [-tests]  [N]

    -examples
        run the examples from the challenge
     
    -tests
        run some tests

    N
        a non-negative integer

    EOS
}


### Input and Output

say odd_letters(shift);


### Implementation
#
# For details see:
# https://github.sommrey.de/the-bears-den/2026/12/11/ch-403.html#task-1

sub odd_letters ($int) {
    state $digits = sequence long, 1, 10;
    state $words = PDL::Char->new(WORDS);
    state $chars = do {my $tmp = $words->uniq; $tmp->where($tmp)};
    state $a = long($words == $chars->(*1,*1))->sumover;

    # digit frequency of $int
    my $df = ($digits == long split //, $int)->sumover;

    sum $a x $df->(*1) % 2;
}


### Examples and Tests

sub run_tests ($examples, $tests) {
    use Data::Dump 'pp';
    return unless $examples || $tests;

    state sub fa {
        [join ', ', map(pp($_), @_)];
    }

    state sub run_example ($args, $expected, $name) {
        my $result = [odd_letters(@$args)];

        is $result, $expected,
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
        plan 1;
        pass 'no tests';
    }) : pass 'skip tests';

    exit;
}
