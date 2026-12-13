#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 402-2,
written by Robbie Hatley on Wed Dec 02, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 402-2: Circular String Rotations
Submitted by: Mohammad Sajid Anwar
You are given a string containing lowercase English letters and
directions array in the form [direction, amount]. The direction
0 is left shift and direction 1 is right shift. Write a script
to apply the sequence of left and right rotations to the given
string and return the final string.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

To solve this problem, I first check the input for validity, then perform the required rotations, then return
the result.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated single-quoted
arguments. Each argument must be a comma-separated list. The initial element of each list must be a string of
lower-case English letters. The remainder of the list must consist of an even number of integers, with all
even-index integers being 0 or 1 and all odd-index integers being positive.
For example:

./ch-2.pl 'test,for,wrong,input' 'dog,1,2,0,1' '' ',1,8,0,5'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   $"=', ';

   # Rotate a string:
   sub rotate ( $aref ) {
      my @array = @$aref;
      my $string = shift @array // '';
      my $l = length $string;
      my $n = scalar @array;
      # Rotation does nothing for strings of length
      # less than 2, so return such strings as-is:
      return $string if $l < 2;
      foreach my $pair_idx (0..$n/2-1) {
         my $parity  = $array[2*$pair_idx+0];
         my $measure = $array[2*$pair_idx+1];
         for (1..$measure) {
            # Right rotate?
            if ($parity) {
               $string = substr($string, -1,   1 )
                        .substr($string,  0, $l-1);
            }
            # Left rotate?
            else {
               $string = substr($string,  1, $l-1)
                        .substr($string,  0,   1 );
            }
         }
      }
      $string;
   }

   # Parse comma-separated lists:
   sub parse_argv_1 ( @bash_args ) {
      my @args = ();
      foreach my $bash_arg (@bash_args) {
         push @args, [map {trim $_} split /,/, $bash_arg, -1];
      }
      @args;
   }

   # Is a given scalar a ref to an array of one string of
   # lower-case English letters followed by an even number
   # of integers, with the even-index integers being 0 or 1
   # and the odd-index integers being positive?
   sub valid ( $aref ) {
      return false unless 'ARRAY' eq reftype $aref;
      my @array = @$aref;
      my $string = shift @array // '';
      my $n = scalar @array;
      return false unless $string =~ m/\A[a-z]*\z/;
      return false unless 0 == $n % 2;
      foreach my $pair_idx (0..$n/2-1) {
         return false unless $array[2*$pair_idx+0] =~ m/\A[01]\z/;
         return false unless $array[2*$pair_idx+1] =~ m/\A[1-9]\d*\z/;
      }
      true;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @arrays = @ARGV ? parse_argv_1(@ARGV) :
(
   ['hello'   ,  1,  3 ,  0,  3         ], # hello
   ['abcd'    ,  1,  6                  ], # cdab
   ['coding'  ,  0,  4 ,  1,  2         ], # dingco
   ['planet'  ,  0, 11 ,  1,  4 ,  0,  2], # netpla
   ['z'       ,  0,  5 ,  1,  9         ], # z
   ['jubilee' ,  0, 12 ,  1,  3 ,  0,  9], # leejubi
);

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $aref (@arrays) {
   say '';
   say "Input = (@$aref)";
   if (!valid($aref) ) {
      warn "Input is invalid.\n";
      next;
   }
   my $original = $$aref[0] // '';
   my $rotated  = rotate($aref);
   say "Original string = \"$original\"";
   say "Rotated  string = \"$rotated\"";
}
