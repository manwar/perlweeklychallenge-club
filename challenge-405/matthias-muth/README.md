# Divide and Conquer

**Challenge 405 solutions in Perl by Matthias Muth**

## Task 1: Single Character Delta

> You are given two strings, $source and $target.<br/>
> Write a script if you can transform $source into $target using exactly one of the following operations.<br/>
> Insert: add one character into $source to form $target<br/>
> Delete: Remove one character from $source to form $target<br/>
> Replace: Change one character in $source to a different character to form $target
>
> **Example 1**
>
> ```text
> Input: $source = "ab"
>        $target = "acb"
> Output: true
>
> Insert 'c' in 'ab'.
> ```
>
> **Example 2**
>
> ```text
> Input: $source = "1203"
>        $target = "1213"
> Output: true
>
> Replace '0' with '1' in '1203'.
> ```
>
> **Example 3**
>
> ```text
> Input: $source = "a"
>        $target = ""
> Output: true
>
> Delete 'a' from 'a'.
> ```
>
> **Example 4**
>
> ```text
> Input: $source = "cab"
>        $target = "ad
> Output: false
>
> Requires more than one edit.
> ```
>
> **Example 5**
>
> ```text
> Input: $source = "abc"
>        $target = "abc"
> Output: false
>
> Zero edits needed.
> ```

Using a 'Divide and Conquer' strategy to find a solution,
I look at the possible transformations one by one,
checking the conditions that must be met to determine
whether the respective transformation was applied:

* Insert: one character was added to `$source` to form `$target`:

  The length of `$source` is one less than the length of `$target`.

  `$target`  contains all the characters from `$source`,
  with one additional character inserted at the start,
  or anywhere between the other characters, or at the end.

  Using Example 1, a regular expression match could look like this:

  ```perl
      ( $source, $target ) = ( "ab", "acb" );
      $target =~ /^ .? a .? b .? $/x;
  ```

  Any of the `.?` patterns can match an added character.
  Since we also know that `$target` is exactly one character longer
  than `$source`, we know that exactly only one of these `.?` patterns
  must match the single added character.
  All the other characters must match exactly.

  We don't need to know which character was inserted,
  or where it was inserted.
  We can simply return `true` as the result.

* Delete: one character from `$source` was removed to form `$target`:

  The length of  `$target` is one less than the length of `$source`.

  Here, we can use a regular expression
  that contains all the characters from `$source`,
  but makes each of them optional. For example:
  
      ( $source, $target ) = ( "abc", "ac" );
      $target =~ /^ a? b? c? $/x;
  
  Using similar reasoning about the lengths as before,
  we know that exactly one of the characters is missing,
  while all others must match.
  
  Again, we don't need to know which character was deleted.
  We can simply return `true` as the result.
  
* Replace: one character was changed in $source
  to a different character to form $target:

  The lengths of `$source` and `$target` are equal,
  and all the characters of `$source` and `$target` are equal
  except for exactly one position.

  To verify this, I use a trick:<br/>
  An XOR operation of all characters of `$source`
  and all characters of `$target` characters
  turns all equal characters into null bytes.
  Only at positions where the two characters differ
  do we get a non-null result.
  Perl makes this easy with the *string XOR* operator `^.`. 
  
  We can then remove the null bytes using `tr/\0//dr`.
  The length of the resulting string must be exactly 1,
  indicating that there was one position where characters differed.

Putting these conditions into code, I combined the first two cases
(insertion or deletion of a character),
because both are based on creating a regular expression
and then matching the target string against it.

This is my solution for this task:

```perl
use v5.36;

sub single_character_delta( $source, $target ) {
    # Check for addition or deletion of exactly one character.
    if ( abs( length( $source ) - length( $target ) ) == 1 ) {
        my $re =
            length( $source ) < length( $target )
            ? ( ".?" . ( join ".?", split //, $source ) . ".?" )
            : join "", map "$_?", split //, $source;
        return $target =~ /^$re$/;
    }
    # Check for a change of exactly one character.
    return length( $source ) == length( $target )
        && length( ( $source ^. $target ) =~ tr/\0//dr ) == 1;
}
```

## Task 2: Substring Counter

> You are given a string of lowercase English letters.<br/>
> Write a script to find the total count of contiguous non-empty substrings whose characters are all identical. Each positional occurrence of a uniform substring is counted separately by summing over every consecutive run of matching characters.
>
> **Example 1**
>
> ```text
> Input: $str = "zzzz"
> Output: 10
>
> Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "abcd"
> Output: 4
>
> Substrings ("a", "b", "c", "d") have one distinct letter => 4.
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "xxyyxx"
> Output: 9
>
> Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
> Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "bbbabbb"
> Output: 13
>
> "bbb" (3 -> 6 substrings)
> "a" (1 -> 1 substring)
> "bbb" (3 -> 6 substrings)
> 6 + 1 + 6 = 13
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "m"
> Output: 1
> ```

In this task, I use 'Divide and Conquer' for the actual data.

'Divide' means finding every run that consists of one and the same character.
That's easy to do with a regular expression using a back reference:

```perl
    $str =~ /(.)\g-1*/g;
```

We just need to be careful about the fact that the matched text is stored
in the `$&` variable after each match.
If we used the regular expression above to put the results into an array
or process them as a list,
we would get the contents of all parenthesized captures.
But as the only capture we use is to provide the first letter
for the backreference,
we would only get those individual characters as a result.  

'Conquer' means counting the number of possible substrings
in each of the runs we found.
We don't actually need to generate the substrings themselves.
It is enough to calculate how many there are.

For example, the run `"aaaaa"` can be split into these substrings:

  `"aaaaa"`: 1 time, at position 0,<br/>
  `"aaaa"`:   2 times, at positions 0 and 1,<br/>
  `"aaa"`:     3 times, at positions 0, 1 and 2.<br/>
  `"aa"`:       4 times, at positions 0, 1, 2 and 3.<br/>
  `"a"`:         5 times, at positions 0, 1, 2, 3 and 4.<br/>

We can generalize this:
The number of possible substrings of a run of length $n$
is $1+2+\dots+n$, and there is a well-known formula for this:

```math
\displaystyle 1 + 2 + \dots + n = \sum_{i=1}^n{i} = \frac{ n ( n + 1 ) }{ 2 }
```

So all we need to do is
to calculate `length( $& ) * ( length( $& ) + 1 ) / 2`
for each of the runs we find in the 'Divide' step,
and add up the results.

This is my solution for this task:

```perl
use v5.36;

sub substring_counter( $str ) {
    my $count = 0;
    $count += length( $& ) * ( length( $& ) + 1 ) / 2
        while $str =~ /(.)\g-1*/g;
    return $count;
}
```

#### **Thank you for the challenge!**
