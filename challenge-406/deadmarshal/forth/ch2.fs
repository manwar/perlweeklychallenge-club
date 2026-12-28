require test/ttester.fs

: SCORE ( c -- n) [CHAR] a - 1+ ;
: TOTAL ( a u -- n)
  0 -ROT OVER + SWAP ( sum end start )
  ?DO I C@ SCORE + LOOP ;
: EQUAL-SCORE ( a u -- flag )
  2DUP TOTAL -ROT ( sum a u )
  DUP IF 1- THEN
  OVER + SWAP
  0 -ROT
  ?DO
    I C@ SCORE +
    2DUP 2* = IF 2DROP TRUE UNLOOP EXIT THEN
  LOOP
  2DROP FALSE ;

T{ s" aa"   EQUAL-SCORE -> TRUE  }T
T{ s" az"   EQUAL-SCORE -> FALSE }T
T{ s" fcba" EQUAL-SCORE -> TRUE  }T
T{ s" aaaa" EQUAL-SCORE -> TRUE  }T
T{ s" abed" EQUAL-SCORE -> FALSE }T

