#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 403 Task 2

Submitted by: Mohammad Sajid Anwar
=head2 Balanced Number

You are given a string containing only digits.

Write a script to find out if the given number is balanced. A string of digits is balanced
if the sum of the digits at even indices is equal to the sum of digits at odd indices.

=head3 Example 1:

Input: $num = "11"
Output: true

Odd: 1
Even: 1

=head3 Example 2:

Input: $num = "4202"
Output: true

Odd:  4,0 => 4 + 0 => 4
Even: 2,2 => 2 + 2 => 4

=head3 Example 3:

Input: $num = "25"
Output: false

=head3 Example 4:

Input: $num = "937186"
Output: false

Odd: 9,7,8 => 9 + 7 + 8 => 24
Even: 3,1,6 => 3 + 1 + 6 => 10

=head3 Example 5:

Input: $num = "998877"
Output: true

=end pod

subset Digits of Str where / ^ <[0..9]>* $ /;

multi balanced-number(Digits $str --> Bool) {
    $str.comb[0, 2 ... *].sum == $str.comb[1, 3 ... *].sum;
}

multi balanced-number($str) {
    die "Unexpected input $str - must contain only digits";
}

#| determine if digit string STR is balanced
multi MAIN(Str:D $str) {
    say balanced-number($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "11", output => True));
    @tests.push(%( input => "4202", output => True));
    @tests.push(%( input => "25", output => False));
    @tests.push(%( input => "937186", output => False));
    @tests.push(%( input => "998877", output => True));
    @tests.push(%( input => "121", output => True));
    @tests.push(%( input => "0", output => True));
    @tests.push(%( input => "00", output => True));
    @tests.push(%( input => "", output => True));

    my @should-throw;
    @should-throw.push(%( input => "12A" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is balanced-number(.<input>), .<output>, "{ .<input> }";
    }
    for @should-throw {
        throws-like { balanced-number(.<input>) },
                    Exception,
                    "dies on { .<input> }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, '1', :out, :err);
    is $proc.out.slurp(:close).trim, 'False', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
