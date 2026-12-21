Basic :: #import "Basic";

substring_counter :: (s:string) -> u64 {
  sum,run:u64;
  for i: 0..s.count-1 {
    if i > 0 && s[i] == s[i-1] run += 1;
    else run = 1;
    sum += run;
  }
  return sum;
}

main :: () {
  tests := string.["zzzz","abcd","xxyyxx","bbbabbb","m"];
  results := u64.[10,4,9,13,1];
  for tests {
    Basic.assert(substring_counter(it) == results[it_index]);
  }
}

