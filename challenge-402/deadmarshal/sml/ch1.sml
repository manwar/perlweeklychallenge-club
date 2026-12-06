structure Ch1 : sig
  val lettersOnlyHex : string -> string
end = struct
  fun lettersOnlyHex s =
      let
        val valid =
          case String.explode s of
            [] => false
          | c :: rest =>
            let val ds = if c = #"-" orelse c = #"+"
                         then rest
                         else c :: rest
            in not (null ds) andalso List.all Char.isDigit ds end

        val n =
          if valid then
            (case IntInf.fromString s of
               SOME v => v
             | NONE => raise Fail "badarg")
          else raise Fail "badarg"

        val hex = String.map (fn #"~" => #"-" | c => Char.toUpper c)
                             (IntInf.fmt StringCvt.HEX n)

        fun conv #"1" = #"I"
          | conv #"0" = #"O"
          | conv c = c
      in
        if CharVector.exists (fn c => c >= #"2" andalso c <= #"9") hex
        then ""
        else String.map conv hex
      end
end

val _ =
  let
    val l = List.map Ch1.lettersOnlyHex ["16","10","2748","4098"]
  in
    print ("[" ^ String.concatWith ", " l ^ "]\n")
  end

