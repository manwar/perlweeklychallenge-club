Basic :: #import "Basic";
String :: #import "String";

balanced_number :: (s:string) -> bool {
  t:int;
  for c:s t = c - t;
  return t == 0;
}

main :: () {
  Basic.print("%\n",balanced_number("11"));
  Basic.print("%\n",balanced_number("4202"));
  Basic.print("%\n",balanced_number("25"));
  Basic.print("%\n",balanced_number("937186"));
  Basic.print("%\n",balanced_number("998877"));
}

