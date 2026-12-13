MODULE Ch2 EXPORTS Main;

IMPORT SIO,Text;

PROCEDURE BalancedNumber(READONLY S:TEXT):BOOLEAN =
  VAR Temp:INTEGER;
  BEGIN
    FOR I := 0 TO Text.Length(S)-1 DO
      WITH C = ORD(Text.GetChar(S,I)) - ORD('0') DO
        Temp := C - Temp
      END
    END;
    RETURN Temp = 0
  END BalancedNumber;

BEGIN
  SIO.PutBool(BalancedNumber("11")); SIO.Nl();
  SIO.PutBool(BalancedNumber("4202")); SIO.Nl();
  SIO.PutBool(BalancedNumber("25")); SIO.Nl();
  SIO.PutBool(BalancedNumber("937186")); SIO.Nl();
  SIO.PutBool(BalancedNumber("998877")); SIO.Nl()
END Ch2.

