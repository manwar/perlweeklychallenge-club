#!/opt/homebrew/bin/bash

while read line
do   ((total = 0))
     ((cur_l = 0))
     prev=" "
     for  ((i = 0; i < ${#line}; i ++))
     do   if   [[ $prev == ${line:$i:1} ]]
          then ((cur_l ++))
          else ((cur_l = 1))
          fi
          ((total += cur_l))
          prev=${line:$i:1}
     done
     echo $total
done
