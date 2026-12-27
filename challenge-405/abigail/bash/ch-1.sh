#!/opt/homebrew/bin/bash

IFS=";"

while read line
do   set $line
     source=$1
     target=$2

     ((r = ${#source} - ${#target}))
     if   ((r < -1 || r > 1))
     then echo false
          continue
     fi

     if   ((r == 0))
     then ((diff = 0))
          for ((i = 0; i < ${#source}; i ++))
          do  if   [[ ${source:$i:1} != ${target:$i:1} ]]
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
      then tmp=$source
           source=$target
           target=$tmp
      fi

      for  ((i = j = 0; i < ${#source} && j < ${#target}; i ++))
      do   if   [[ ${source:$i:1} == ${target:$j:1} ]]
           then ((j ++))
           fi
      done

      if   ((j == ${#target}))
      then echo true
      else echo false
      fi
done
