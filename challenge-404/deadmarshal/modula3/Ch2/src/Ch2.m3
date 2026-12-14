MODULE Ch2 EXPORTS Main;

IMPORT SIO,Text,TextExtras;

PROCEDURE TotalDistance(READONLY S:TEXT):CARDINAL =
  CONST KEYBOARD = "qwertyuiopasdfghjklzxcvbnm";
  VAR Prev,Sum,Idx:CARDINAL;
  BEGIN
    FOR I := 0 TO Text.Length(S)-1 DO
      WITH C = Text.GetChar(S,I) DO
        IF TextExtras.FindChar(KEYBOARD,C,Idx) THEN
          INC(Sum,ABS(Prev - Idx));
          Prev := Idx;
          Idx := 0
        END
      END
    END;
    RETURN Sum
  END TotalDistance;

BEGIN
  SIO.PutInt(TotalDistance("top")); SIO.Nl();
  SIO.PutInt(TotalDistance("reed")); SIO.Nl();
  SIO.PutInt(TotalDistance("zap")); SIO.Nl();
  SIO.PutInt(TotalDistance("qqq")); SIO.Nl();
  SIO.PutInt(TotalDistance("wer")); SIO.Nl();
  SIO.PutInt(TotalDistance("")); SIO.Nl()
END Ch2.

