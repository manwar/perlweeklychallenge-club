# Totally Extracted

**Challenge 404 solutions in Perl by Matthias Muth**

## Task 1: Vowel Extractor

> You are given a string of lowercase English letters.<br/>
> Write a script to filter out every vowel (a, e, i, o, u) while preserving the relative order of all remaining characters and return the resulting string, or an empty string if no non-vowel characters remain.
>
> **Example 1**
>
> ```text
> Input: $str = "algorithm"
> Output: "lgrthm"
>
> The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "uoiea"
> Output: ""
>
> Every character in the input is one of the five vowels, so all characters are dropped.
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "rhythms"
> Output: "rythms"
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "baaabaa"
> Output: "bb"
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "z"
> Output: "z"
> ```

I know. There is more than one way to do it.

But would any Perl programmer *not* use regular expressions for this task?

This is the obvious solution that comes to mind first:

```perl
    return $str =~ s/[aeiou]//gr;
```

But then again: There have to be other ways.
And there is at least one that might be even more appropriate here:

```perl
    return $str =~ tr/aeiou//dr;
```

The `tr///` operator, officially called *Transliteration Quote-Like Operator* in [perldoc](https://perldoc.perl.org/perlop#Transliteration-Quote-Like-Operators), actually is *not* a regular expression operator.

`s///` has to start up the regular expression engine for each call,
which is not the case for `tr///`.
My expectation thus was that that `tr///` would be faster than `s///`.

I ran a little benchmark, using a string of 2600 characters
(`"abcdefghijklmnopqrstuvwxyz" x 100`)
as the parameter for the two versions of the `vowel_extractor` function.
This is the result:

```text
                       Rate  vowel_extractor_s vowel_extractor_tr
vowel_extractor_s   39010/s                 --               -94%
vowel_extractor_tr 637155/s              1533%                 --
```

So no doubt, `tr///` is *much* faster than `s///`.<br/>And that makes this my complete solution for this task:

```perl
use v5.36;

sub vowel_extractor( $str ) {
    return $str =~ tr/aeiou//dr;
}
```

## Task 2: Total Distance

> You are given a string of lowercase English letters.<br/>
> Write a script to compute the total distance a single pointer travels from index 0 to type each character sequentially. At each step, the move cost is the absolute difference between the current position and the next character’s position, assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.
>
> **Example 1**
>
> ```text
> Input: $str = "top"
> Output: 9
>
> 't' (index 4) = | 0 - 4 | = 4
> 'o' (index 8) = | 4 - 8 | = 4
> 'p' (index 9) = | 9 - 8 | = 1
> Total distance = 4 + 5 + 1 = 9
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "reed"
> Output: 14
>
> 'r' (index 3)  = | 0 - 3  | = 3
> 'e' (index 2)  = | 3 - 2  | = 1
> 'e' (index 2)  = | 2 - 2  | = 0
> 'd' (index 12) = | 2 - 12 | = 10
> Total distance = 3 + 1 + 0 + 10 = 14
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "zap"
> Output: 29
>
> 'z' (index 19) = | 0 - 19| = 19
> 'a' (index 10) = |19 - 10| = 9
> 'p' (index 9)  = |10 - 9 | = 1
> Total distance = 19 + 9 + 1 = 29
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "qqq"
> Output: 0
>
> 'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each step.
> Total distance = 0 + 0 + 0 = 0
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "wer"
> Output: 3
>
> 'w' (index 1) = |0 - 1| = 1
> 'e' (index 2) = |1 - 2| = 1
> 'r' (index 3) = |2 - 3| = 1
> Total distance = 1 + 1 + 1 = 3
> ```

I first set up a lookup hash for the positions of the keyboard keys. This way, I don't need to use `index(...)` to look for a position every time I process a character.

A typical idiom for setting up a hash with indexes uses a `map` call:

```perl
    my %pos = map { substr( "qwertyuiopasdfghjklzxcvbnm", $_, 1 ) => $_ } 0..25;
```

There also is a nice and elegant way that uses a hash slice assignment. But this needs two statements, one for declaring the hash, one for assigning the values:

```perl
    my %pos;
    @pos{ split //, "qwertyuiopasdfghjklzxcvbnm" } = 0..25;
```

With `use feature declared_refs`  (available since Perl 5.26, but still in 'experimental' status as of Perl 5.44), both the declaration and the assignment can be written in a single statement (even though you have to add two lines to your boilerplate code):

```perl
    use feature 'declared_refs';
    no warnings 'experimental::declared_refs';

    ( my \%pos )->@{ split "", "qwertyuiopasdfghjklzxcvbnm" } = 0..25;
```

Now, with the position lookup in place, the total distance can be calculated as the sum of the differences in distance between each key's position and its predecessor's.

Walking through the keys, and having each key's predecessor accessible at the same time is a perfect use case for the `slide` function from `List::MoreUteils`. The predecessor and the key itself are available as special variables `$a`  and `$b` in `slide`'s code block. The distance between the two keys therefore is `abs( $pos{$b} - $pos{$a} )`.

As the first key doesn't have a predecessor, but the starting position is defined to be on the keyboard's  `q` key, we prepend a `"q"` to the sequence of keys before 'sliding' through them.

Now the result can be returned in one statement:

```perl
    return sum( slide { abs( $pos{$b} - $pos{$a} ) } "q", split "", $str);
```

This completes my solution for this task:

```perl
use v5.36;
use feature 'declared_refs';
no warnings 'experimental::declared_refs';

use List::Util qw( sum );
use List::MoreUtils qw( slide );

sub total_distance( $str ) {
    ( my \%pos )->@{ split "", "qwertyuiopasdfghjklzxcvbnm" } = 0..25;
    return sum( slide { abs( $pos{$b} - $pos{$a} ) } "q", split "", $str);
}
```

#### **Thank you for the challenge!**
