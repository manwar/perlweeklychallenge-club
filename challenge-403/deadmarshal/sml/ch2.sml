structure Ch2 : sig
  val balancedNumber : string -> bool
end = struct
  fun balancedNumber s =
      let val res = List.foldl (fn (e,acc) => ord(e) - acc)
			       0
			       (String.explode s)
      in
	res = 0
      end  
end

val _ =
  let val l = List.map Ch2.balancedNumber
		       ["11","4202","25","937186","998877"]
    fun printBoolList xs =
	print ("[" ^ String.concatWith ", "
		   (List.map Bool.toString xs) ^ "]\n")
  in
    printBoolList l
  end

