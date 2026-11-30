

# Adding Fractions and Subtracting Digits

**Challenge 401 solutions in Perl by Matthias Muth**

## Task 1: Fractional Addition Subtraction

> You are given a string representing an expression of fraction addition and substraction.<br/>
> Write a script that returns the calculation result of given expression in string format. If final result is an integer, change it to the format of fraction that has a denominator 1.
>
> **Example 1**
>
> ```text
> Input: $expr = "1/2+3/2"
> Output: "2/1"
>
> 1/2 + 3/2 => 4/2 => 2
>
> As specified by the rules, an integer result must be represented as a fraction with denominator 1, yielding "2/1".
> ```
>
> **Example 2**
>
> ```text
> Input: $expr = "-5/2-3/2"
> Output: "-4/1"
>
> -5/2 - 3/2 => -8/2 => -4 => "-4/1".
> ```
>
> **Example 3**
>
> ```text
> Input: $expr = "5/3-5/3"
> Output: "0/1"
>
> 5/3 - 5/3 => 0/3
> Zero divided by any valid non-zero denominator reduces to "0/1".
> ```
>
> **Example 4**
>
> ```text
> Input: $expr = "10/10-1/10+2/5"
> Output: "13/10"
>
> 10/10 - 1/10 + 2/5 => 9/10 + 4/10 => 13/10.
> 13/10 is already irreducible, so the output is "13/10".
> ```
>
> **Example 5**
>
> ```text
> Input: $expr = "1/6+1/6+1/6"
> Output: "1/2"
>
> 1/6 + 1/6 + 1/6 => 3/6 => 1/2
> ```

The choice for this task is whether to let an existing module do the work, or to implement it myself.

For an existing module that deals with rational numbers, `Math::BigRat` is a natural choice. It is a core module, so we don't introduce any CPAN dependencies.

For sure, the benefit of using a module like that is that it deals with edge cases like overflow situations much better
than anything I can write myself in short time. But since I do The Weekly Challenge 'just for fun', I will try both:

#### The `Math::BigRat` solution

This actually is simple:

* initialize our result as a `Math::BigRat` number containing zero,
* extract a fraction from the input string using a regular expression,
* add or subtract the number to or from our result,
* repeat for all numbers in the input string,
* return the result as a string representing the fraction.  

To make it simpler, the regular expression for extracting the fractions can extract the leading `+` or `-` sign together with the fraction itself (optionally, as the first fraction does not have a sign). This is a little trick that this turns the binary `+` or `-`  operators into unary operators with the sign of the fraction. We then can always *add* that fraction to the result, and don't need to distinguish between addition or subtraction. For example 4, this means that we actually interpret the input string like this:

```text
"10/10-1/10+2/5"
=> ( 10/10 ) + ( -1/10 ) + ( +2/5 )
```

For returning the fraction string, we can use the `bstr` method. The fraction is automatically reduced as much as possible by `Math::BigRat`, to the point where whole integer numbers don't have a denominator part. We need to add a `"/1"` in that case.

```perl
use v5.36;
use Math::BigRat;

sub fractional_addition_subtraction_bigrat( $expr ) {
    my $fraction = Math::BigRat->bzero;
    $fraction->badd( $& )
        while $expr =~ m<[+-]?\d+/\d+>g;
    return fraction->bstr . ( $result->is_int ? "/1" : "" );
}
```

This makes for a short solution, easy to write, and (hopefully) easy to read. 

#### Doing the math myself

But of course I wouldn't participate in The Weekly Challenge if I wasn't interested in puzzling out my own solution. So here I go.

The structure is similar, except that I need to reduce the fractions myself instead of letting `Math::BigRat` do that work. But thatÄs not too complicated, it just means dividing both the numerator and the denominator by their *greatest common divisor*.

Now even if I just stated that I am interested in implementing  things myself, determining the *GCD* of two numbers is something that I readily delegate to a module function. I will use `gcd` from `Math::Prime::Util` here.

My representation of a fraction is an anonymous array containing the numerator and the denominator. Initializing a fraction with a value of zero (i.e. `"0/1"` as a fraction) then looks like this:

```perl
    my $fraction = [ 0, 1 ];
```

Adding two fractions $\frac{a}{b}$ and $\frac{c}{d}$ is done using this formula:

```math
\frac{a}{b} + \frac{c}{d} = \frac{a \, d}{b \, d} + \frac{b \, c}{b \, d} = \frac{ a \, d + c \, b }{ b \, d }
```

Then, the resulting fraction can be reduced (numerator and denominator divided by their GCD) with the help of the `gcd` function:

```perl
        my $gcd = gcd( $fraction->@* );
        $_ /= $gcd
            for $fraction->@*;
```

The resulting complete solution is not much more complicated than the previous one:

```perl
use Math::Prime::Util qw( gcd );

sub fractional_addition_subtraction( $expr ) {
    my $fraction = [ 0, 1 ];
    while ( $expr =~ m<([+-]?\d+)/(\d+)>g ) {
        # Add the fraction.
        $fraction = [ $fraction->[0] * $2 + $1 * $fraction->[1],
                      $fraction->[1] * $2 ];
        # Reduce the fraction.
        my $gcd = gcd( $fraction->@* );
        $_ /= $gcd
            for $fraction->@*;
    }
    return "$fraction->[0]/$fraction->[1]";
}
```

#### Runtime Comparison

I ran a benchmark to compare the two solutions. The result astonished me:

```text
           Rate BigRat    own
BigRat  17300/s     --   -95%
own    330830/s  1812%     --
```

My own solution is more than 18 times faster! I guess the effort was worth it.

## Task 2: Reconstruct Digits

> You are given a string containing an out-of-order English representation of digits 0-9.<br/>
> Write a script to return the digits in ascending order.
>
> **Example 1**
>
> ```text
> Input: $str = "zroezerotwotwotwo"
> Output: "00222"
>
> 'z' appears two times => two "zero"
> 'w' appears three times => three "two"
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "sveeneinght"
> Output: "78"
>
> 'g' appears one time => one "eight"
> Removing the letters of "eight" leaves "sveen".
> Now 'v' appears one time => one "seven"
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "onenineninefive"
> Output: "1599"
>
> 'f' appears one time => one "five"
> After removing "five", 'o' appears one time => one "one".
> The remaining letters are "ninenine", where 'i' appears two times => two "nine".
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "zeroonetwothreeeightfivesixsevenninefour"
> Output: "0123456789"
>
> The input contains the scrambled letters of every single digit from 0 through 9 exactly once:
> "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine".
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "ninenineninenine"
> Output: "9999"
>
> Character counts: 'n' = 8, 'i' = 4, 'e' = 4.
> Every set of letters matches "nine", giving four 9s.
> ```

#### Finding the order in which to remove digits

The examples give some hints on how to recognize which number words are contained in the string so that their letters can be removed:

> ```text
> 'z' appears two times => two "zero"
> 'w' appears three times => three "two"
> ```

It seems that some number words have a unique identifying letter that occurs only in that word. But not all number words have that.

As a consequence, the order of removal is important:

Consider the string `"fourseveneight"`, for example. Clearly, it contains the letters from `"four"`, `"seven"` and `"eight"`. But if we try extracting the number words in natural order ("zero", "one", "two", etc.), we will find that "three" is the first word whose letters are all contained in the string, so it can be removed. But removing the letters of "three" leaves us with a string from which in fact no other number word can be extracted.

Removing the "three" 'stole' the letters from the other number words.

The remedy is to  first remove the number words that have a unique identifying letter. This table shows the number of letters that each number word contains:

|             |  "e"  | "f" | "g" | "h" | "i" | "n" | "o" | "r" | "s" | "t" | "u" | "v" | "w" | "x" | "z" |
| :---------: | :---: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: |
| **"zero"** |   1   |         |         |         |         |         |    1    |    1    |         |         |         |         |         |         |    1    |
|  **"one"**  |   1   |         |         |         |         |    1    |    1    |         |         |         |         |         |         |         |         |
|  **"two"**  |       |         |         |         |         |         |    1    |         |         |    1    |         |         |    1    |         |         |
| **"three"** |   2   |         |         |    1    |         |         |         |    1    |         |    1    |         |         |         |         |         |
| **"four"**  |       |    1    |         |         |         |         |    1    |    1    |         |         |    1    |         |         |         |         |
| **"five"**  |   1   |    1    |         |         |    1    |         |         |         |         |         |         |    1    |         |         |         |
|  **"six"**  |       |         |         |         |    1    |         |         |         |    1    |         |         |         |         |    1    |         |
| **"seven"** |   2   |         |         |         |         |    1    |         |         |    1    |         |         |    1    |         |         |         |
| **"eight"** |   1   |         |    1    |    1    |    1    |         |         |         |         |    1    |         |         |         |         |         |
| **"nine"**  |   1   |         |         |         |    1    |    2    |         |         |         |         |         |         |         |         |         |
|   **\*SUM\***   | 9 |  2  |  **1**  |  2  |  4  |  4  |  4  |  3  |  2  |  3  |  **1**  |  2  |  **1**  |  **1**  |  **1**  |

Looking at the SUM row,
the letters that identify one specific digit uniquely are  `"g"`, `"u"`, `"w"`, `"x"`, and `"z"`. 

If one of these identifying letter is present, it can only come from the corresponding number word: 

```text
"g" => "eight"
"u" => "four"
"w" => "two"
"x" => "six"
"z" => "zero"
```

We can therefore remove these number words safely.

Once we have removed all of those, the situation has changed. Now, only these number words can still be present in the string: 

|             | "e"  |  "f"  |  "h"  | "i"  | "n"  |  "o"  |  "r"  |  "s"  |  "t"  | "v"  |
| :---------: | :--: | :---: | :---: | :--: | :--: | :---: | :---: | :---: | :---: | :--: |
|  **"one"**  |  1   |       |       |      |  1   |   1   |       |       |       |      |
| **"three"** |  2   |       |   1   |      |      |       |   1   |       |   1   |      |
| **"five"**  |  1   |   1   |       |  1   |      |       |       |       |       |  1   |
| **"seven"** |  2   |       |       |      |  1   |       |       |   1   |       |  1   |
| **"nine"**  |  1   |       |       |  1   |  2   |       |       |       |       |      |
|   **SUM**   |  7   | **1** | **1** |  2   |  4   | **1** | **1** | **1** | **1** |  2   |

Now we have another set of identifying letters, and we can safely remove these number words at this time if they are present.

```text
"f" => "five"
"h", "r", "t" => "three"
"o" => "one"
"s" => "seven"
```

After that, only "`nine"` can still be present, which we check last.

In summary, we can remove the letters of the number words in this order:

```text
"zero", "two", "four", "six", "eight", "one", "three", "five", "seven", "nine"
```

#### String manipulation: Not needed!

Actually it is not necessary to really extract the letters from the string.
We only need to keep count of the letters,
and extracting a number word's letters then only means to deduct from the counts.

The complete solution below uses `List::MoreUtils`'  `frequency` function to count the letters, first of the input string, then of each number word as it is processed.

With the comments in the code and the explanations above, it should be possible to understand the solution.


```perl
use v5.36;

use List::Util qw( all );
use List::MoreUtils qw( frequency );

sub reconstruct_digits( $str ) {

    state @words = qw( zero one two three four five six seven eight nine );

    # Determine the frequency of all letters in the input string.
    my %n_letters = frequency( split "", $str );

    # Remove number words in an order that ensures that
    # no removal 'steals' letters from possible later number words.
    # See my blog for why this works.
    my @result_digits;
    for ( qw( 0 2 4 6 8 1 3 5 7 9 ) ) {
        # Get the count of letters in this number word.
        my %n_word_letters = frequency split "", $words[$_];
        
        # Remove this word's letters if all of them are present,
        # and repeat as long as this is possible.
        while ( all { ( $n_letters{$_} // 0 ) >= $n_word_letters{$_} }
            keys %n_word_letters )
        {
            # Subtract the number of occurrences of each letter
            # from the number of letters left in the string.
            $n_letters{$_} -= $n_word_letters{$_}
                for keys %n_word_letters;

            # Add this digit to the result.
            push @result_digits, $_;
        }
    }
    # Return the result digits, sorted, as a string.
    return join "", sort @result_digits;
}
```

#### **Thank you for the challenge!**
