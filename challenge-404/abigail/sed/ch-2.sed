#!/opt/homebrew/bin/gsed

#
# Order: qwertyuiopasdfghjklzxcvbnm
#

#
# Make pairs ("<x;y>") of each (overlapping) pair of input characters.
# The first character will be paired with a space. The last character
# will only be paired with the previous character.
#
# This turns 'reed' into '< ;r><r;e><e;e><e;d>'
#
s/([a-z])/\1\1/g;    # Duplicate each character
s/^/ /;              # Add a leading space
s/(.)(.)/<\1;\2>/g;  # Pair up the result
s/.$//;              # Remove the last character


#
# Replace each letter with an amount of spaces equal to its position
# in the given order. This turns each of the pairs described above
# into "<===...=;=...===>".
#
# An input of 'reed' will now be '< ;===><===;==><==;==><==;============>'.
#
s/q//g
s/w/=/g
s/e/==/g
s/r/===/g
s/t/====/g
s/y/=====/g
s/u/======/g
s/i/=======/g
s/o/========/g
s/p/=========/g
s/a/==========/g
s/s/===========/g
s/d/============/g
s/f/=============/g
s/g/==============/g
s/h/===============/g
s/j/================/g
s/k/=================/g
s/l/==================/g
s/z/===================/g
s/x/====================/g
s/c/=====================/g
s/v/======================/g
s/b/=======================/g
s/n/========================/g
s/m/=========================/g

#
# Remove an equal (and maximal) amount of ='s from each pair. This means
# that each pair now has a number of ='s equal to the (absolute) difference
# of the indices of the letter.
#
# An input of 'reed' will now be '< ;===><=><><==========>'
#
s/(=+);\1//g

#
# Remove all characters which are not ='s. What we're left with is a
# string whose length is the requested answer.
#
# For an input of 'reed', we're now left with '=============='.
#
s/[^=]+//g

#
# Turn the unary answer into a decimal one. We first turn this into
# an intermediate form: "jjjiiihhhgggfffeeedddcccbbbaaa", where the
# number of a's will be the unit digit, the number of b's the tens digit,
# the number of c's will be the hundreds digit, etc. Care has to be taken
# to handle zero occurrences of a letter.
#
# Note that the largest number we can deal with is 9,999,999,999,999.
#
# The input of 'reed' will now be 'baaaa'.
#
s/=/a/g
s/a{10}/b/g; s/b$/b0/
s/b{10}/c/g; s/c([a-a0])/c0\1/
s/c{10}/d/g; s/d([a-b0])/d0\1/
s/d{10}/e/g; s/e([a-c0])/e0\1/
s/e{10}/f/g; s/f([a-d0])/f0\1/
s/f{10}/g/g; s/g([a-e0])/g0\1/
s/g{10}/h/g; s/h([a-f0])/h0\1/
s/h{10}/i/g; s/i([a-g0])/i0\1/
s/i{10}/j/g; s/j([a-h0])/j0\1/
s/j{10}/k/g; s/k([a-i0])/k0\1/
s/k{10}/l/g; s/l([a-j0])/l0\1/
s/l{10}/m/g; s/m([a-k0])/m0\1/

#
# Fill in the digits
#
# This leaves '14' for an unput of 'reed'.
#
s/([a-j])\1{8}/9/g
s/([a-j])\1{7}/8/g
s/([a-j])\1{6}/7/g
s/([a-j])\1{5}/6/g
s/([a-j])\1{4}/5/g
s/([a-j])\1{3}/4/g
s/([a-j])\1{2}/3/g
s/([a-j])\1{1}/2/g
s/([a-j])/1/g

#
# Handle a result of 0
#
s/^$/0/
