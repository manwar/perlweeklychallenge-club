#!/opt/homebrew/bin/bash

while read line
do   ((total = 0))
     ((dir   = 1))
     for ((i = 0; i < ${#line}; i ++))
     do  ((total += ${line:$i:1} * (dir *= -1)))
     done
     if   [ $total -eq 0 ]
     then echo true
     else echo false
     fi
done
