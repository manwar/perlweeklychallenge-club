#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 402 Task 2

Submitted by: Mohammad Sajid Anwar
=head2 Circular String Rotations

You are given a string containing lowercase English letters and directions array in the
form [direction, amount]. The direction 0 is left shift and direction 1 is right shift.

Write a script to apply the sequence of left and right rotations to the given string and
return the final string.

=head3 Example 1:

Input: $str = "hello"
       @directions = ([1, 3], [0, 3])
Output: "hello"

Operation 1: [1,3]
Right 1: "ohell"
Right 2: "lohel"
Right 3: "llohe"

Operation 2: [0, 3]
Left 1: "lohel"
Left 2: "ohell"
Left 3: "hello"

=head3 Example 2:

Input: $str = "abcd"
       @directions = ([1, 6])
Output: "cdab"

=head3 Example 3:

Input: $str = "coding"
       @directions = ([0, 4], [1, 2])
Output: "dingco"

=head3 Example 4:

Input: $str = "planet"
       @directions = ([0, 11], [1, 4], [0, 2])
Output: "netpla"

=head3 Example 5:

Input: $str = "z"
       @directions = ([0, 5], [1, 9])
Output: "z"

=head3 Example 6:

Input: $str = "jubilee"
       @directions = ([0, 12], [1, 3], [0, 9])
Output: "leejubi"

=end pod

sub circular-string-rotations(Str:D $str, @directions --> Str) {
    die "Unexpected $str - must only be lower case" unless $str ~~ / ^ <[a..z]>* $ /;
    for @directions -> $d {
        die "Unexpected $d - directions are tuples" unless $d ~~ Positional && $d.elems == 2;
        unless $d.head (elem) [0, 1] {
            die "Unexpected direction { $d.head } - must be 0 or 1";
        }
        unless $d.tail ~~ Int:D {
            die "Unexpected amount { $d.tail } - must be an integer";
        }
    }
    $str.comb.List.rotate(@directions.map({ .head == 0 ?? .tail !! -.tail }).sum).join;
    #         ^ apparently rotate(0) consumes the Seq without replacing it
    #         "foo".comb.rotate(0).join;  The iterator of this Seq is already...
    #         "foo".comb.rotate(1).join;  oof
}

#| rotate STR by applying DIRECTIONS
multi MAIN(Str:D $str, #= string of lowercase letters
           *@directions where .all ~~ / ^ <[lLrR]>'-'?<[0..9]>+ $ / #= L|R{AMOUNT}
          ) {
    my @parsed;
    for @directions -> $d {
        my $heading = $d.substr(0, 1).uc eq 'L' ?? 0 !! 1;
        my $amount = $d.substr(1).Int;
        @parsed.push([$heading, $amount]);
    }
    say circular-string-rotations($str, @parsed);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => ("hello", ([1, 3], [0, 3])),
                   output => "hello"));
    @tests.push(%( input => ("abcd", ([1, 6],)),
                   output => "cdab"));
    @tests.push(%( input => ("coding", ([0, 4], [1, 2])),
                   output => "dingco"));
    @tests.push(%( input => ("planet", ([0, 11], [1, 4], [0, 2])),
                   output => "netpla"));
    @tests.push(%( input => ("z", ([0, 5], [1, 9])),
                   output => "z"));
    @tests.push(%( input => ("jubilee", ([0, 12], [1, 3], [0, 9])),
                   output => "leejubi"));
    @tests.push(%( input => ("", ([0, 12], [1, 3], [0, 9])),
                   output => ""));
    @tests.push(%( input => ("foo", ()),
                   output => "foo"));
    @tests.push(%( input => ("foo", ([0, -1],)),
                   output => "ofo"));


    my @should-throw;
    @should-throw.push(%( input => ("Foo", ())));
    @should-throw.push(%( input => ("f0o", ())));
    @should-throw.push(%( input => ("foo", ([2, 1],))));
    @should-throw.push(%( input => ("foo", ([-1, 1],))));
    @should-throw.push(%( input => ("foo", (["a", 1],))));
    @should-throw.push(%( input => ("foo", ([1, "a"],))));
    @should-throw.push(%( input => ("foo", ([1,],))));
    @should-throw.push(%( input => ("foo", ([1, 1, 1],))));

    plan @tests + @should-throw + 3;
    for @tests {
        is circular-string-rotations(|.<input>), .<output>, "{ .<input>.raku }";
    }
    for @should-throw {
        throws-like { circular-string-rotations(|.<input>) },
                    Exception,
                    "dies on { .<input>.raku }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'foo', 'L1', :out, :err);
    is $proc.out.slurp(:close).trim, 'oof', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
