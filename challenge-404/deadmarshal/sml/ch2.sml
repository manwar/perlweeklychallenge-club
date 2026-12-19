structure Ch2 : sig
  val totalDistance : string -> int
end = struct
  fun totalDistance s =
      let val keyboard = "qwertyuiopasdfghjklzxcvbnm"
	fun position c =
	    case CharVector.findi (fn(_,k) => k = c) keyboard of
	      SOME (i,_) => i
	    | NONE => ~1
	fun step(c,(prev,sum)) =
	    let val idx = position c
	    in (idx,sum + Int.abs(prev-idx)) end
	val (_,sum) = CharVector.foldl step (0,0) s
      in
	sum
      end  
end

val _ =
  let val l = List.map Ch2.totalDistance
		       ["top","reed","zap","qqq","wer"]
    fun printIntList xs =
	print ("[" ^ String.concatWith ", "
		   (List.map Int.toString xs) ^ "]\n")
  in
    printIntList l
  end

