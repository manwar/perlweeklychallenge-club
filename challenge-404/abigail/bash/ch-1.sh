#!/opt/homebrew/bin/bash

while read input
do    echo ${input//[aeiou]/}
done
