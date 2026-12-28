require test/ttester.fs

: ABBREVIATION-MAGIC ( a u -- a2 u2 )
  DUP 2 < IF EXIT THEN
  OVER C@ >R \ R: first
  2DUP + 1- C@ \ a u last
  <# HOLD \ a u 
  NIP 2 - 0 #S \ 0 0 
  R> HOLD
  #> ;

T{ S" dig" ABBREVIATION-MAGIC S" d1g" COMPARE -> 0 }T
T{ S" internationalization" ABBREVIATION-MAGIC S" i18n" COMPARE -> 0 }T
T{ S" weekly" ABBREVIATION-MAGIC S" w4y" COMPARE -> 0 }T
T{ S" perl" ABBREVIATION-MAGIC S" p2l" COMPARE -> 0 }T
T{ S" challenge" ABBREVIATION-MAGIC S" c7e" COMPARE -> 0 }T

