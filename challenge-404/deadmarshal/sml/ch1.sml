structure Ch1 : sig
  val vowelExtractor : string -> string
end = struct
  fun vowelExtractor s =
  let fun isVowel #"a" = true
    | isVowel #"e" = true
    | isVowel #"i" = true
    | isVowel #"o" = true
    | isVowel #"u" = true
    | isVowel #"A" = true
    | isVowel #"E" = true
    | isVowel #"I" = true
    | isVowel #"O" = true
    | isVowel #"U" = true
    | isVowel _ = false
    val chars = String.explode s
  in
    String.implode(List.filter(fn c => not (isVowel c)) chars)
  end
end

val _ =
  let val l = List.map Ch1.vowelExtractor
		       ["algorithm","uoiea","rhythms","baaabaa","z"]
    fun printList xs = app (fn s => print(s ^ " ")) xs
  in
    printList l
  end


