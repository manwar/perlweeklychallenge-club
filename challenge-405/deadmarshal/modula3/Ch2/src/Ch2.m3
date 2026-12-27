MODULE Ch2 EXPORTS Main;

IMPORT SIO,Text;

PROCEDURE SubstringCounter(READONLY S:TEXT):CARDINAL =
VAR
  Sum,Run:CARDINAL;
BEGIN
  FOR I := 0 TO Text.Length(S)-1 DO
    IF I > 0 AND Text.GetChar(S,I) = Text.GetChar(S,I-1) THEN INC(Run)
    ELSE Run := 1
    END;
    INC(Sum,Run)
  END;
  RETURN Sum
END SubstringCounter;

BEGIN
  SIO.PutInt(SubstringCounter("zzzz")); SIO.Nl();
  SIO.PutInt(SubstringCounter("abcd")); SIO.Nl();
  SIO.PutInt(SubstringCounter("xxyyxx")); SIO.Nl();
  SIO.PutInt(SubstringCounter("bbbabbb")); SIO.Nl();
  SIO.PutInt(SubstringCounter("m")); SIO.Nl()
END Ch2.

