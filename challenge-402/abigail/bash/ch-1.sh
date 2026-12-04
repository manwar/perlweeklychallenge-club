#!/opt/homebrew/bin/bash

while read line
do    printf -v output %X $line
      output=${output//1/I}
      output=${output//0/O}
      echo   ${output/%*[0-9]*/}
done
