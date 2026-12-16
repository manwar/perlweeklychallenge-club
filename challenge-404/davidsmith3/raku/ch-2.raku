#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 404 Task 2

Submitted by: Mohammad Sajid Anwar
=head2 Total Distance

You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index 0 to type
each character sequentially. At each step, the move cost is the absolute difference
between the current position and the next character’s position, assuming the keyboard
layout 'qwertyuiopasdfghjklzxcvbnm'.

=head3 Example 1:

Input: $str = "top"
Output: 9

't' (index 4) = | 0 - 4 | = 4
'o' (index 8) = | 4 - 8 | = 4
'p' (index 9) = | 9 - 8 | = 1
Total distance = 4 + 5 + 1 = 9

=head3 Example 2:

Input: $str = "reed"
Output: 14

'r' (index 3)  = | 0 - 3  | = 3
'e' (index 2)  = | 3 - 2  | = 1
'e' (index 2)  = | 2 - 2  | = 0
'd' (index 12) = | 2 - 12 | = 10
Total distance = 3 + 1 + 0 + 10 = 14

=head3 Example 3:

Input: $str = "zap"
Output: 29

'z' (index 19) = | 0 - 19| = 19
'a' (index 10) = |19 - 10| = 9
'p' (index 9)  = |10 - 9 | = 1
Total distance = 19 + 9 + 1 = 29

=head3 Example 4:

Input: $str = "qqq"
Output: 0

'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each
step.  Total distance = 0 + 0 + 0 = 0

=head3 Example 5:

Input: $str = "wer"
Output: 3

'w' (index 1) = |0 - 1| = 1
'e' (index 2) = |1 - 2| = 1
'r' (index 3) = |2 - 3| = 1
Total distance = 1 + 1 + 1 = 3

=end pod

my $KEYBOARD = 'qwertyuiopasdfghjklzxcvbnm';
my @LETTERS = $KEYBOARD.comb.sort;

subset LowercaseLetters of Str where / ^ [@LETTERS]* $ /;

multi total-distance(LowercaseLetters $str --> Int) {
    my $prev = 0;
    my $sum = 0;
    for $str.comb -> $c {
        my $curr = $KEYBOARD.index($c);
        $sum += abs($curr - $prev);
        $prev = $curr;
    }
    $sum;
}

multi total-distance($str) {
    die "Unexpected input $str - must consist only of {@LETTERS}";
}

#| compute the total distance covered by typing STR on a linear keyboard
multi MAIN(Str:D $str) {
    say total-distance($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "top", output => 9));
    @tests.push(%( input => "reed", output => 14));
    @tests.push(%( input => "zap", output => 29));
    @tests.push(%( input => "qqq", output => 0));
    @tests.push(%( input => "wer", output => 3));
    @tests.push(%( input => "q", output => 0));
    @tests.push(%( input => "qw", output => 1));
    @tests.push(%( input => "m", output => 25));
    @tests.push(%( input => "qwertyuiopasdfghjklzxcvbnm", output => 25));
    @tests.push(%( input => "mnbvcxzlkjhgfdsapoiuytrewq", output => 50));
    @tests.push(%( input => "qm", output => 25));
    @tests.push(%( input => "qmq", output => 50));
    @tests.push(%( input => "eol", output => 18));
    @tests.push(%( input => "tlj", output => 20));
    @tests.push(%( input => "umx", output => 30));

    my @should-throw;
    @should-throw.push(%( input => "A" ));
    @should-throw.push(%( input => "foo!" ));
    @should-throw.push(%( input => "bar4" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is total-distance(.<input>), .<output>, "{ .<input> }";
    }
    for @should-throw {
        throws-like { total-distance(.<input>) },
                    Exception,
                    "dies on { .<input> }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'qwerty', :out, :err);
    is $proc.out.slurp(:close).trim, '5', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
