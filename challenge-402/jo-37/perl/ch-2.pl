#!/usr/bin/perl

use v5.26;
use Test2::V0 qw(!float -no_srand);
use Test2::Tools::Subtest 'subtest_streamed';
use Getopt::Long;
use JSON ();
use File::Basename ();
use constant EXMP => File::Basename::dirname(__FILE__) . 
    '/../../examples/json/ch-2.json';
use experimental 'signatures';

use PDL;
use PDL::Char;


### Options and Arguments

my ($tests, $examples, $verbose);
GetOptions(
    'examples!' => \$examples,
    'tests!'    => \$tests,
    'verbose!'  => \$verbose,
) or usage();

run_tests($examples, $tests);	# tests do not return

usage() unless @ARGV >= 3;

sub usage {
    die <<~EOS;
    $0 - circular string rotations

    usage: $0 [-examples] [-tests] [STR D A...]

    -examples
        run the examples from the challenge
     
    -tests
        run some tests

    STR
        a string

    D A...
        list of (direction amount) pairs

    EOS
}


### Input and Output

say str_rot(@ARGV);


### Implementation
#
# For details see:
# https://github.sommrey.de/the-bears-den/2026/12/04/ch-402.html#task-2

sub str_rot {
    my $str = PDL::Char->new(shift);
    # accept input of any shape
    my ($d, $a) = long(@_)->flat->splitdim(0, 2)->xchg(0, 1)->dog;

    $str->rotate(-inner((-1)**$d, $a) % $str->dim(0))->atstr(0);
}


### Examples and Tests

sub run_tests ($examples, $tests) {
    use Data::Dump 'pp';
    return unless $examples || $tests;

    state sub fa {
        [join ', ', map(pp($_), @_)];
    }

    state sub run_example ($args, $expected, $name) {
        my $result = [str_rot(@$args)];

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
