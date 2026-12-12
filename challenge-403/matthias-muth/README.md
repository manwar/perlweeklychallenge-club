# Flipping Bits for Odds and Balances for Numbers

**Challenge 403 solutions in Perl by Matthias Muth**

## Task 1: Odd Letters

> You are given a positive integer.<br/>
> Write a script to convert each digit in the given integer into its equivalent lowercase English word (‘zero’ to ’nine’) and return count of letters that appear odd number of times.
>
> **Example 1**
>
> ```text
> Input: $int = 5
> Output: 4
>
> Word: "five"
> Each letter (f,i,v,e) appears once, 4 odds.
> ```
>
> **Example 2**
>
> ```text
> Input: $int = 33
> Output: 0
>
> Word: "threethree"
> t,t,r: 2 times
> e: 4 times
>
> None odd times.
> ```
>
> **Example 3**
>
> ```text
> Input: $int = 12
> Output: 4
>
> Word: "onetwo"
> o: 2 times
> n,e,t,w: 1 time
>
> 4 odds.
> ```
>
> **Example 4**
>
> ```text
> Input: $int = 204
> Output: 7
>
> Word: "twozerofour"
>
> o: 3 times
> r: 2 times
> t,w,z,e,f,u: 1 time
> ```
>
> **Example 5**
>
> ```text
> Input: $int = 123
> Output: 5
>
> Word: "onetwothree"
>
> o,t: 2 times
> e: 3 times
> n,w,h,r: 1 time
> ```

My solution is based on maintaining an 'oddness bit' for every letter as I process word by word.

There are 26 letters, so I need 26 bits, one for each letter. 26 bits easily fit into any Perl integer, even on a 32-bit Perl installation.

Each digit word (`"zero"`, `"one"`,  `"two"`, `"three"`, etc.) has an 'oddness signature': a bit mask consisting of 26 bits, one for each letter, indicating which letter appears an odd number of times. These are the oddness signatures of the digit words:

```perl
my @digit_odds = (
   # abcdefghijklmnopqrstuvwxyz
   0b00001000000000100100000001, # zero
   0b00001000000001100000000000, # one
   0b00000000000000100001001000, # two
   0b00000001000000000101000000, # three
   0b00000100000000100100100000, # four
   0b00001100100000000000010000, # five
   0b00000000100000000010000100, # six
   0b00000000000001000010010000, # seven
   0b00001011100000000001000000, # eight
   0b00001000100000000000000000, # nine
);
```

Note that each bit corresponding to a letter in the digit word is set, but letters that appear twice, such as the letter `"e"` in `"three"`, don't have their bit set because they appear an even number of times.

The input value is an integer, consisting of digits. I don't even need to translate the digits into the real words (like `7 => "seven"`). It is enough to directly work with the oddness signature for any given digit, and this can be looked up directly by indexing into the `@digit_odds` array.

All that is left to do is to 'flip' the oddness bits for each incoming digit in a result variable:

```perl
    my $word_odds = 0;
    $word_odds ^= $digit_odds[$_]
        for split "", $int;
```

Then, for the result, we need to count the number of set bits. This, for example, is a solution that is easy to understand:

```perl
    scalar( sprintf( "%b", $word_odds ) =~ tr/1// )
```

It transforms the `$word_odds` integer into its binary representation, then counts the `"1"` characters using the return value of the `tr` operator, which is a well-known Perl idiom for counting characters.

The faster solution is this one, because it does not need to transform the integer into a binary string first:

```perl
    unpack "%32b*", pack "N", $word_odds
```

It puts 32 bits of the integer into a 4-byte sequence using `pack "N"`, then computes a 32-bit checksum using the `"%32b"` format for `unpack`. As there are at most 26 bits set, this effectively returns the number of bits set. A Perl idiom as well, maybe a bit less well known.

This completes my solution, which does not do any string manipulation at all, but only pushes bits around:

```perl
use v5.36;

my @digit_odds = (
   # abcdefghijklmnopqrstuvwxyz
   0b00001000000000100100000001, # zero
   0b00001000000001100000000000, # one
   0b00000000000000100001001000, # two
   0b00000001000000000101000000, # three
   0b00000100000000100100100000, # four
   0b00001100100000000000010000, # five
   0b00000000100000000010000100, # six
   0b00000000000001000010010000, # seven
   0b00001011100000000001000000, # eight
   0b00001000100000000000000000, # nine
   0b00001000000001000001000000, # ten
);

sub odd_letters( $int ) {
    my $word_odds = 0;
    $word_odds ^= $digit_odds[$_]
        for split "", $int;
    return unpack "%32b*", pack "N", $word_odds;    # Number of set bits.
}
```

## Task 2: Balanced Number

> You are given a string containing only digits.<br/>
> Write a script to find out if the given number is balanced. A string of digits is balanced if the sum of the digits at even indices is equal to the sum of digits at odd indices.
>
> **Example 1**
>
> ```text
> Input: $num = "11"
> Output: true
>
> Odd: 1
> Even: 1
> ```
>
> **Example 2**
>
> ```text
> Input: $num = "4202"
> Output: true
>
> Odd:  4,0 => 4 + 0 => 4
> Even: 2,2 => 2 + 2 => 4
> ```
>
> **Example 3**
>
> ```text
> Input: $num = "25"
> Output: false
> ```
>
> **Example 4**
>
> ```text
> Input: $num = "937186"
> Output: false
>
> Odd: 9,7,8 => 9 + 7 + 8 => 24
> Even: 3,1,6 => 3 + 1 + 6 => 10
> ```
>
> **Example 5**
>
> ```text
> Input: $num = "998877"
> Output: true
> ```

My solution for this task is based on a similar idea as for the previous one: Let's compute the result in-place while we walk through the input data, then return a characteristic of what we gathered.

In this case, I alternate adding to a balance or subtracting from it, depending on whether the position of the current digit is even or odd. This makes separate variables for the even and odd sum unnecessary.

Maybe I should note that it doesn't really matter whether we do 0-based or 1-based indexing. This only reverses what is even and what is odd, and thus the balance will start counting in the other direction. But it only matters whether the balance is zero or not in the end.

```perl
use v5.40;
use builtin qw( indexed );

sub balanced_number( $num ) {
    my $balance = 0;
    for my ( $index, $digit ) ( indexed split "", $num ) {
        $balance += $index % 2 == 0 ? $digit : -$digit;
    }
    return $balance == 0;
}
```

There are two 'Modern Perl' concepts here worth being mentioned: the `indexed` builtin, and the multi-variable `for` loop. Both were introduced in Perl 5.36, and since Perl 5.40, both are not 'experimental' anymore, but stable parts of the language.

The two concepts work well together, especially when you need the index *and* the value of each list element within the loop, as is the case here. They make for a concise and clear solution.

#### **Thank you for the challenge!**
