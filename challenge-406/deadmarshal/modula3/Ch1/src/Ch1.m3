MODULE Ch1 EXPORTS Main;

IMPORT SIO,Text,Fmt;

PROCEDURE AbbreviationMagic(READONLY S:TEXT):TEXT =
VAR
  N := Text.Length(S);
BEGIN
  IF N < 2 THEN RETURN S END;
  RETURN Text.Sub(S,0,1) & Fmt.Int(N-2) & Text.Sub(S,N-1,1)
END AbbreviationMagic;

BEGIN
  SIO.PutText(AbbreviationMagic("dig")); SIO.Nl();
  SIO.PutText(AbbreviationMagic("internationalization")); SIO.Nl();
  SIO.PutText(AbbreviationMagic("weekly")); SIO.Nl();
  SIO.PutText(AbbreviationMagic("perl")); SIO.Nl();
  SIO.PutText(AbbreviationMagic("challenge")); SIO.Nl()
END Ch1.

