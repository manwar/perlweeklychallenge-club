structure Ch2 : sig
  val circularStringRotations : string -> (int * int) list -> string
end = struct
  fun circularStringRotations str dirs =
      let
	val n = String.size str
	fun step ((0,a),acc) = acc + a
	  | step ((1,a),acc) = acc - a

	val net = List.foldl step 0 dirs

	val shift = Int.rem (Int.rem(net,n) + n,n)

	val head = String.substring(str,0,shift)
	val tail = String.extract(str,shift,NONE)
      in
	tail ^ head
      end
end

val _ =
  let val l = List.map (fn (s,l) => Ch2.circularStringRotations s l)
		       [("hello",[(1,3),(0,3)]),
			("abcd",[(1,6)]),
			("coding",[(0,4),(1,2)]),
			("planet",[(0,11),(1,4),(0,2)]),
			("z",[(0,5),(1,9)]),
			("jubilee",[(0,12),(1,3),(0,9)])]
  in
    print ("[" ^ String.concatWith ", " l ^ "]\n")
  end

