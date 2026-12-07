#!/usr/bin/env -S perl -w
#

use v5.36;
use feature 'try';

sub rotate_str($str, @rot_args) {
  die 'invalid string argument' unless (
    defined($str) && $str =~ /^[[:lower:]]*$/
  );
  my $strlen = length($str);
  return $str if $strlen < 2;

  my $rot_count = 0;
  foreach my $rot_arg (@rot_args) {
    die 'invalid control array argument' unless (
      $rot_arg && ref($rot_arg) eq 'ARRAY' &&
      @$rot_arg == 2 &&
      (grep {/^\d+$/} @$rot_arg) == 2
    );
    my ($dir_el, $count_el) = @$rot_arg;
    die 'invalid direction argument' unless (
      $dir_el == 0 || $dir_el == 1
    );

    if ($dir_el) {
      $rot_count += $count_el;
    }
    else {
      $rot_count -= $count_el;
    }
  }

  return $str unless $rot_count;
  $rot_count %= $strlen;

  return substr($str, -$rot_count) .
    substr($str, 0, $strlen - $rot_count);
}


use Test::Simple tests => 3;

ok(rotate_str('abcde', [1, 5], [0, 3]) eq 'deabc');
ok(rotate_str('abcde', [0, 5], [1, 3]) eq 'cdeab');
my $except = '';
try {
  rotate_str('abcde', 5, 3);
}
catch ($e) {
  $except = $e
}
ok($except =~ /\binvalid\b.*\barray\b/);
