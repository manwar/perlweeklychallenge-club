MODULE Ch1 EXPORTS Main;

IMPORT SIO,Text;
  
PROCEDURE SingleCharacterDelta(READONLY S,T:TEXT):BOOLEAN =
VAR
  M := Text.Length(S);
  N := Text.Length(T);
BEGIN
  IF M < N THEN RETURN SingleCharacterDelta(T,S) END;
  IF M-N > 1 THEN RETURN FALSE END;
  FOR I := 0 TO N-1 DO
    IF Text.GetChar(S,I) # Text.GetChar(T,I) THEN
      IF M = N THEN RETURN Text.Sub(S,I+1) = Text.Sub(T,I+1) END;
      RETURN Text.Sub(S,I+1) = Text.Sub(T,I)
    END
  END;
  RETURN M = N+1
END SingleCharacterDelta;

BEGIN
  SIO.PutBool(SingleCharacterDelta("ab","acb")); SIO.Nl();
  SIO.PutBool(SingleCharacterDelta("1203","1213")); SIO.Nl();
  SIO.PutBool(SingleCharacterDelta("a","")); SIO.Nl();
  SIO.PutBool(SingleCharacterDelta("cab","ad")); SIO.Nl();
  SIO.PutBool(SingleCharacterDelta("abc","abc")); SIO.Nl()
END Ch1.

