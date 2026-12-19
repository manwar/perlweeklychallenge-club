MODULE Ch1 EXPORTS Main;

IMPORT SIO,Text,CharSeq;

PROCEDURE IsVowel(READONLY C:CHAR):BOOLEAN =
  BEGIN
    CASE C OF
      'a','e','i','o','u',
      'A','E','I','O','U' => RETURN TRUE
    ELSE
      RETURN FALSE
    END
  END IsVowel;

PROCEDURE VowelExtractor(READONLY S:TEXT):TEXT =
  VAR
    N := Text.Length(S);
    SB := NEW(CharSeq.T).init(N);
    Ret := "";
  BEGIN
    FOR I := 0 TO N-1 DO
      WITH C = Text.GetChar(S,I) DO
        IF NOT IsVowel(C) THEN SB.addhi(C) END
      END
    END;
    FOR I := 0 TO SB.size()-1 DO
      Ret := Ret & Text.FromChar(SB.get(I))
    END;
    RETURN Ret
  END VowelExtractor;

BEGIN
  SIO.PutText(VowelExtractor("algorithm")); SIO.Nl();
  SIO.PutText(VowelExtractor("uoiea")); SIO.Nl();
  SIO.PutText(VowelExtractor("rhythms")); SIO.Nl();
  SIO.PutText(VowelExtractor("baaabaa")); SIO.Nl();
  SIO.PutText(VowelExtractor("z")); SIO.Nl()
END Ch1.

