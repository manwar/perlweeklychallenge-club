#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 403 Task 1

Submitted by: Mohammad Sajid Anwar
=head2 Odd Letters

You are given a positive integer.

Write a script to convert each digit in the given integer into its equivalent lowercase
English word (‘zero’ to ’nine’) and return count of letters that appear odd number of
times.

=head3 Example 1:

Input: $int = 5
Output: 4

Word: "five"
Each letter (f,i,v,e) appears once, 4 odds.

=head3 Example 2:

Input: $int = 33
Output: 0

Word: "threethree"
t,t,r: 2 times
e: 4 times

None odd times.

=head3 Example 3:

Input: $int = 12
Output: 4

Word: "onetwo"
o: 2 times
n,e,t,w: 1 time

4 odds.

=head3 Example 4:

Input: $int = 204
Output: 7

Word: "twozerofour"

o: 3 times
r: 2 times
t,w,z,e,f,u: 1 time

=head3 Example 5:

Input: $int = 123
Output: 5

Word: "onetwothree"

o,t: 2 times
e: 3 times
n,w,h,r: 1 time

=end pod

subset PositiveInt of Int where * > 0;

my %NUM-NAMES = 0 => <z e r o>,
                1 => <o n e>,
                2 => <t w o>,
                3 => <t h r e e>,
                4 => <f o u r>,
                5 => <f i v e>,
                6 => <s i x>,
                7 => <s e v e n>,
                8 => <e i g h t>,
                9 => <n i n e>;

multi odd-letters(PositiveInt $int --> Int) {
    $int.Int.Str.comb.flatmap({ |%NUM-NAMES{$_} }).Bag.grep({ .value !%% 2 }).elems;
}

multi odd-letters($int) {
    die "Unexpected input $int - must be positive integer";
}

#| return count of letters that appear an odd number of times after converting
#| positive INT to lowercase English
multi MAIN(Str:D $int) {
    say odd-letters($int);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => 5, output => 4));
    @tests.push(%( input => 33, output => 0));
    @tests.push(%( input => 12, output => 4));
    @tests.push(%( input => 204, output => 7));
    @tests.push(%( input => 123, output => 5));
    @tests.push(%( input => 333, output => 3));
    @tests.push(%( input => 7915260834, output => 8));

    my @should-throw;
    @should-throw.push(%( input => ""));
    @should-throw.push(%( input => -1));

    plan @tests + @should-throw + 3;
    for @tests {
        is odd-letters(.<input>), .<output>, "{ .<input> }";
    }
    for @should-throw {
        throws-like { odd-letters(.<input>) },
                    Exception,
                    "dies on { .<input> }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, '02', :out, :err);
    is $proc.out.slurp(:close).trim, '3', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
