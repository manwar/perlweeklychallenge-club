#!/opt/homebrew/bin/bash

IFS=";"

while read line
do   set $line
     left=$1
     right=$2

     ((r = ${#left} - ${#right}))
     if   ((r < -1 || r > 1))
     then echo false
          continue
     fi

     if   ((r == 0))
     then ((diff = 0))
          for ((i = 0; i < ${#left}; i ++))
          do  if   [[ ${left:$i:1} != ${right:$i:1} ]]
              then ((diff ++))
              fi
          done
          if   ((diff == 1))
          then echo true
          else echo false
          fi
          continue
      fi

      if   ((r < 0))
      then tmp=$left
           left=$right
           right=$tmp
      fi

      for  ((i = j = 0; i < ${#left} && j < ${#right}; i ++))
      do   if   [[ ${left:$i:1} == ${right:$j:1} ]]
           then ((j ++))
           fi
      done

      if   ((j == ${#right}))
      then echo true
      else echo false
      fi
done
