Basic :: #import "Basic";

score :: inline (c:u8) -> int {
  return cast(int)c - #char "a" + 1;
}

equal_score :: (s:string) -> bool {
  total := 0;
  for c:s total += score(c);
  left := 0;
  for c:s {
    left += score(c);
    if 2 * left == total return true;
  }
  return false;
}

main :: () {
  tests := string.["aa","az","fcba","aaaa","abed"];
  results := bool.[true,false,true,true,false];
  for tests {
    Basic.assert(equal_score(it) == results[it_index]);
  }
}

