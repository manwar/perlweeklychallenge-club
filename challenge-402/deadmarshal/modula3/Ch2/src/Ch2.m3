MODULE Ch2 EXPORTS Main;

IMPORT SIO,Text;

VAR
  A1 := ARRAY[0..1],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{1,3},
  ARRAY[0..1] OF CARDINAL{0,3}};

  A2 := ARRAY[0..0],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{1,6}};

  A3 := ARRAY[0..1],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{0,4},
  ARRAY[0..1] OF CARDINAL{1,2}};
  
  A4 := ARRAY[0..2],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{0,11},
  ARRAY[0..1] OF CARDINAL{1,4},
  ARRAY[0..1] OF CARDINAL{0,2}};

  A5 := ARRAY[0..1],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{0,5},
  ARRAY[0..1] OF CARDINAL{1,9}};
  
  A6 := ARRAY[0..2],[0..1] OF CARDINAL{
  ARRAY[0..1] OF CARDINAL{0,12},
  ARRAY[0..1] OF CARDINAL{1,3},
  ARRAY[0..1] OF CARDINAL{0,9}};
          
PROCEDURE CircularStringRotations(
    READONLY Str:TEXT;
    READONLY Dirs:ARRAY OF ARRAY OF CARDINAL):TEXT =
  VAR Shift := 0;
  BEGIN
    FOR I := FIRST(Dirs) TO LAST(Dirs) DO
      IF Dirs[I][0] # 0 THEN
        DEC(Shift,Dirs[I][1])
      ELSE
        INC(Shift,Dirs[I][1])
      END
    END;
    Shift := Shift MOD Text.Length(Str);
    RETURN Text.Sub(Str,Shift) & Text.Sub(Str,0,Shift)
  END CircularStringRotations;

BEGIN
  SIO.PutText(CircularStringRotations("hello",A1)); SIO.Nl();
  SIO.PutText(CircularStringRotations("abcd",A2)); SIO.Nl();
  SIO.PutText(CircularStringRotations("coding",A3)); SIO.Nl();
  SIO.PutText(CircularStringRotations("planet",A4)); SIO.Nl();
  SIO.PutText(CircularStringRotations("z",A5)); SIO.Nl();
  SIO.PutText(CircularStringRotations("jubilee",A6)); SIO.Nl()  
END Ch2.

