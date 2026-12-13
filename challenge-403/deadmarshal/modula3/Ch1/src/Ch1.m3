MODULE Ch1 EXPORTS Main;

IMPORT SIO,Fmt,Text,CharIntHashMap;

PROCEDURE CountLetters(READONLY S:TEXT):CARDINAL =
  VAR
    H := CharIntHashMap.Create();
    V,Count:INTEGER;
    Vals:REF ARRAY OF INTEGER;
  BEGIN
    FOR I := 0 TO Text.Length(S)-1 DO
      WITH C = Text.GetChar(S,I) DO
        IF CharIntHashMap.Exists(H,C) THEN
          V := CharIntHashMap.Get(H,C);
          EVAL CharIntHashMap.Update(H,C,V+1)
        ELSE
          CharIntHashMap.Insert(H,C,1)
        END
      END
    END;
    Vals := CharIntHashMap.Values(H);
    FOR I := FIRST(Vals^) TO LAST(Vals^) DO
      IF Vals[I] MOD 2 # 0 THEN INC(Count) END
    END;
    RETURN Count
  END CountLetters;

PROCEDURE OddLetters(READONLY N:CARDINAL):CARDINAL =
  CONST
    H = ARRAY OF TEXT{"zero","one","two","three","four",
                      "five","six","seven","eight","nine"};
  VAR
    S:TEXT := Fmt.Int(N);
    Concat:TEXT := "";
  BEGIN
    FOR I := 0 TO Text.Length(S)-1 DO
      WITH C = ORD(Text.GetChar(S,I)) - ORD('0') DO
        Concat := Concat & H[C]
      END
    END;
    RETURN CountLetters(Concat)
  END OddLetters;

BEGIN
  SIO.PutInt(OddLetters(5)); SIO.Nl();
  SIO.PutInt(OddLetters(33)); SIO.Nl();
  SIO.PutInt(OddLetters(12)); SIO.Nl();
  SIO.PutInt(OddLetters(204)); SIO.Nl();
  SIO.PutInt(OddLetters(123)); SIO.Nl()
END Ch1.

