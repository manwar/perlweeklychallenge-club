#!/opt/homebrew/bin/bash

declare -A index
order="qwertyuiopasdfghjklzxcvbnm"
for ((i = 0; i < ${#order}; i ++))
do  ((index[${order:$i:1}] = $i))
done


while read line
do    ((distance = 0))
      ((pindex   = 0))
      for ((i = 0; i < ${#line}; i ++))
      do  ((cindex = ${index[${line:$i:1}]}))
          ((distance += (cindex > pindex ? cindex - pindex : pindex - cindex)))
          ((pindex = cindex))
      done
      echo $distance
done
