#!/bin/perl

=pod

L<https://theweeklychallenge.org/blog/perl-weekly-challenge-404#TASK2>

Author: Niels 'PerlBoy' van Dijke

Task 2: Total Distance
Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index 0
to type each character sequentially. At each step, the move cost is the absolute
difference between the current position and the next character’s position, assuming
the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.

=cut

use Test2::V0 qw(-no_srand);
use exact 'v5.32', -signatures;

use List::Util qw(sum);
use List::MoreUtils qw(slide);

sub totalDistance ($s) {
  state $cm //= 'qwertyuiopasdfghjklzxcvbnm';
  state $i //= 0;
  state $dm //= { map { ($_,$i++) } split //,$cm };

  sum(slide{abs(($dm->{$a}//0)-$dm->{$b})} split //," $s");  
}

is(totalDistance('top'),9,'Example 1');
is(totalDistance('reed'),14,'Example 2');
is(totalDistance('zap'),29,'Example 3');
is(totalDistance('qqq'),0,'Example 4');
is(totalDistance('wer'),3,'Example 5');

done_testing;
