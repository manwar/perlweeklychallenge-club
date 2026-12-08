structure Ch1 : sig
  val oddLetters : int -> int
end = struct
  infix 8 |>;
  fun x |> f = f x;
  
  structure CharDict = RedBlackMapFn(struct
    type ord_key = char
    val compare = Char.compare
  end)
  
  structure IntDict = RedBlackMapFn(struct
    type ord_key = int
    val compare = Int.compare
  end)

  fun countLetters (s : string) : int =
      let
	val m = List.foldl
		  (fn (c,acc) =>
		     let
		       val cur = case CharDict.find(acc,c) of
				   SOME n => n
				 | NONE   => 0
		     in
		       CharDict.insert(acc,c,cur+1)
		     end)
		  CharDict.empty
		  (String.explode s)
      in
	CharDict.foldli
	  (fn (_,v,acc) => if v mod 2 = 1 then acc + 1 else acc)
	  0
	  m
      end

  fun oddLetters n =
      let
	val digitWords =
	  List.foldl
            (fn ((k, v), d) => IntDict.insert (d, k, v))
            IntDict.empty
            [(0,"zero"),(1,"one"),(2,"two"),
             (3,"three"),(4,"four"),(5,"five"),
             (6,"six"),(7,"seven"),(8,"eight"),
             (9,"nine")]
	val str =
	  Int.toString n
		       |> String.explode
		       |> List.map
		       (fn c =>
			  let val d = Char.ord c - Char.ord #"0"
			  in
			    case IntDict.find(digitWords,d) of
			      SOME w => w
			    | NONE   => ""
			  end)
		       |> String.concat
      in
	countLetters str
      end
end

val _ =
  let val l = List.map Ch1.oddLetters [5,33,12,204,123]
    fun printIntList xs =
	print ("[" ^ String.concatWith ", "
		   (List.map Int.toString xs) ^ "]\n")
  in
    printIntList l
  end

