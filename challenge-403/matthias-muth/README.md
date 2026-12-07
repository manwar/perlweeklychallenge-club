# IO in Hex and Strings in Circles

**Challenge 402 solutions in Perl by Matthias Muth**

## Task 1: Letters Only Hex

> You are given a string representing a decimal integer >= 1 without leading zeros.<br/>
> Write a script that to convert the given string into its uppercase hexadecimal representation. Replace every digit ‘0’ with the letter ‘O’, also replace every digit ‘1’ with the letter ‘I’. The resulting string should only contain characters: ‘A’, ‘B’, ‘C’, ‘D’, ‘E’, ‘F’, ‘I’, and ‘O’.
>
> **Example 1**
>
> ```text
> Input: $expr = "16"
> Output: "IO"
> ```
>
> **Example 2**
>
> ```text
> Input: $expr = "10"
> Output: "A"
> ```
>
> **Example 3**
>
> ```text
> Input: $expr = "2748"
> Output: "ABC"
> ```
>
> **Example 4**
>
> ```text
> Input: $expr = "4098"
> Output: ""
>
> Hex equivalent: 1002 => IOO2
> Mostly valid characters (1, 0, 0), but fails because of a single '2'.
> ```

For me, this is a clear case for regular expression substitutions.

After turning the number into its uppercase hexadecimal representation
using `sprintf( "%X", $expr )`,
two `s///g` substitutions replace all `0`s by `O`s and all `1`s by `I`s.

The empty string will be returned if the result contains any non-letter, otherwise, the result itself. No check is needed for the case, because there cannot be any lowercase letters.

The solution is simple enough, and looks very Perl'ish to me:

```perl
use v5.36;

sub letters_only_hex( $expr ) {
    my $result = sprintf( "%X", $expr ) =~ s/0/O/gr =~ s/1/I/gr;
    return $result =~ /[^A-FIO]/ ? "" : $result;
}
```

## Task 2: Circular String Rotations

> You are given a string containing lowercase English letters and directions array in the form [direction, amount]. The direction 0 is left shift and direction 1 is right shift.<br/>
> Write a script to apply the sequence of left and right rotations to the given string and return the final string.
>
> **Example 1**
>
> ```text
> Input: $str = "hello"
>        @directions = ([1, 3], [0, 3])
> Output: "hello"
>
> Operation 1: [1,3]
> Right 1: "ohell"
> Right 2: "lohel"
> Right 3: "llohe"
>
> Operation 2: [0, 3]
> Left 1: "lohel"
> Left 2: "ohell"
> Left 3: "hello"
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "abcd"
>        @directions = ([1, 6])
> Output: "cdab"
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "coding"
>        @directions = ([0, 4], [1, 2])
> Output: "dingco"
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "planet"
>        @directions = ([0, 11], [1, 4], [0, 2])
> Output: "netpla"
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "z"
>        @directions = ([0, 5], [1, 9])
> Output: "z"
> ```
>
> **Example 6**
>
> ```text
> Input: $str = "jubilee"
>        @directions = ([0, 12], [1, 3], [0, 9])
> Output: "leejubi"
> ```

Rotating a string can be done one character at a time, repeating it for the wanted number of times.

But the shorter way to do it is to extract the part to be rotated from the left side of the string, and re-append it at the back. For example:

* Rotate `"abcdefg"` left by 2:

  ```text
      ab cdefg
      >> ||||| vv 
         cdefg ab
  ```

  The part to be moved can be extracted from the string with `substr( $str, 0, $amount, "" )`. This returns the first `$amount` characters of `$str`, and, given the fourth parameter of `""`,  replaces them by `""` in `$str` at the same time, effectively removing them.

  Now we can simply re-append that extracted part to the end of the string. The `substr` side effect of removing the first part is completed during the evaluation of the right side of the assignment, so at the time the assignment is done, `$str` only contains the remaining part.

  ```perl
      $str .= substr( $str, 0, $amount, "" );       # Rotate left = move to the right.
  ```

* Rotate `"abcdefg"` right by 2:

              abcde fg
           vv-|||||-<<
           fg abcde
   For rotating right, we need to remove `$amount` characters from the end of the string, and *pre*pend them to the string:

   ```perl
       $str = substr( $str, -$amount, $amount, "" ) . $str
   ```

   This looks dangerous, because we rely on the fact that the `substr` expression is evaluated first, including the removal of a part of the string, before the *modified* contents of `$str` then is appended. I have learned that in Perl, it is not a good idea to change a variable in an expression using side effects, and then use the same variable within the same expression. The outcome might not be predictable.

* But there's safer option for rotating right:<br/>
   Rotating the string `$str` right by `$amount`  characters is equivalent to rotating it left by `length( $str ) - $amount`  characters.

   We thus can use the same method as for rotating left. The operation is the same, only that here, the length of the extracted part  is not `$amount`, but `length( $str ) - $amount`. For the above example:

   Rotate `"abcdefg"` right by 2, equivalent to rotating it left by `length(  "abcdefg" ) - 2`:

   ```text
       abcde fg
       >>>>>-||-vvvvv
             fg abcde
   ```

We can use the same method for both directions, with a conditional expression for the length of the part to be extracted.

Now all we have to do is loop over the input directions, which are passed as a list of two-value arrayrefs, each containing  the direction and the amount. (The use of the word 'directions' may be a bit confusing. I probably would have used the word 'directives' for the parameters, and 'direction ' only to distinguish between left or right rotation.)

I use a 'Modern Perl' construct here: a multi-variable `for` loop. The subroutine parameter `$directions` is an arrayref that itself contains two-valued array_refs. To use them in the multi-value `for` loop, I first flatten the nested arrays into a single list of value pairs:

```perl
    map $_->@*, $directions->@*
```

This turns the input structure, as in Example 4,

```perl
    $directions = [ [0, 11], [1, 4], [0, 2] ]
```

into an single list:

```perl
    ( 0, 11, 1, 4, 0, 2 )
```

The `for` loop then extracts two values at a time from this list, assigning them to the lexical loop variables `$dir` and `$amount`.

Adding a safeguard for shifting amounts that are greater than the length of the string, this is the complete solution: 

```perl
use v5.36;

sub circular_string_rotations( $str, $directions ) {
    for my ( $dir, $amount ) ( map $_->@*, $directions->@* ) {
        $amount %= length( $str );
        my $length_to_move = $dir ? length( $str ) - $amount : $amount;
        $str .= substr( $str, 0, $length_to_move, "" );
    }
    return $str;
}
```

#### **Thank you for the challenge!**
