#!/opt/homebrew/bin/bash

shopt -s patsub_replacement

declare -A letters

words=(zero one two thr four five six svn eigth ie)

while read input
do    letters=()

      for ((i = 0; i < ${#input}; i ++))
      do  digit=${words[${input:$i:1}]}
          for ((j = 0; j < ${#digit}; j ++))
          do  ((letters[${digit:$j:1}] ++))
          done
      done

      ((odd = 0))
      for x in ${letters[@]}
      do   ((odd += $x % 2))
      done

      echo $odd

done
