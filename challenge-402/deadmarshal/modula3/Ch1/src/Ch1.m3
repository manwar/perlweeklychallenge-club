MODULE Ch1 EXPORTS Main;

IMPORT SIO,Text,Scan,Lex,FloatMode;

PROCEDURE LettersOnlyHex(READONLY S:TEXT):TEXT =
  VAR
    M,D:INTEGER;
    Res := "";
  BEGIN
    TRY M := Scan.Int(S)
    EXCEPT
    | Lex.Error,FloatMode.Trap => RETURN ""
    END;

    IF M < 0 THEN RETURN "" END;
    
    REPEAT
      D := M MOD 16;
      M := M DIV 16;
      CASE D OF
        0 => Res := "O" & Res
      | 1 => Res := "I" & Res
      | 10..15 =>
          Res := Text.FromChar(VAL(ORD('A') + D - 10,CHAR)) & Res
      ELSE
        RETURN ""
      END
    UNTIL M = 0;
    RETURN Res
  END LettersOnlyHex;
  
BEGIN
  SIO.PutText(LettersOnlyHex("16")); SIO.Nl();
  SIO.PutText(LettersOnlyHex("10")); SIO.Nl();
  SIO.PutText(LettersOnlyHex("2748")); SIO.Nl();
  SIO.PutText(LettersOnlyHex("4098")); SIO.Nl()  
END Ch1.

