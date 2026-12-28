Basic :: #import "Basic";

abbreviation_magic :: (s:string) -> string {
  n := s.count;
  if n < 2 return s;
  first := string.{1,s.data};
  last := string.{1,s.data+n-1};
  return Basic.tprint("%1%2%3",first,n-2,last);
}

main :: () {
  tests := string.["dig","internationalization","weekly",
    "perl","challenge"];
  results := string.["d1g","i18n","w4y","p2l","c7e"];
  for tests {
    Basic.assert(abbreviation_magic(it) == results[it_index]);
  }
}

