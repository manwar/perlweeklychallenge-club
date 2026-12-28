MODULE Ch2 EXPORTS Main;

IMPORT SIO,Text;

PROCEDURE EqualScore(READONLY S:TEXT):BOOLEAN =
PROCEDURE Score(READONLY I:CARDINAL):CARDINAL =
BEGIN
  RETURN ORD(Text.GetChar(S,I)) - ORD('a') + 1
END Score;
VAR
  L := 0;
  N := Text.Length(S);
  Sum:CARDINAL;
BEGIN
  FOR I := 0 TO N-1 DO INC(Sum,Score(I)) END;
  FOR I := 0 TO N-1 DO
    INC(L,Score(I));
    IF 2 * L = Sum THEN RETURN TRUE END;
  END;
  RETURN FALSE
END EqualScore;

BEGIN
  SIO.PutBool(EqualScore("aa")); SIO.Nl();
  SIO.PutBool(EqualScore("az")); SIO.Nl();
  SIO.PutBool(EqualScore("fcba")); SIO.Nl();
  SIO.PutBool(EqualScore("aaaa")); SIO.Nl();
  SIO.PutBool(EqualScore("abed")); SIO.Nl()
END Ch2.

