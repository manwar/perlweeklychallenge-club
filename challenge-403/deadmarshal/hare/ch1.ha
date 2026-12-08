use fmt;
use strconv;
use strings;

fn count_letters(s:str) (u64 | nomem) = {
  let h:[255]u8 = [0...];
  let v = 0u64,count = 0u64;
  let chars:[]u8 = strings::toutf8(s);
  for(let i = 0z; i < len(chars); i += 1) {
    const c = chars[i] - '0';
    if(h[c] != 0) {h[c] = h[c]+1;}
    else h[c] = 1;
  };
  for(let i = 0z; i < len(h); i += 1) {
    if(h[i] % 2 != 0) count += 1;
  };
  return count;
};

fn odd_letters(n:u64) (u64 | nomem) = {
  const h:[10]str = ["zero","one","two","three","four",
    "five","six","seven","eight","nine"];
  const s:[]u8 = strings::toutf8(strconv::u64tos(n));
  let concat = "";
  defer free(concat);
  for(let i = 0z; i < len(s); i += 1) {
    concat = strings::concat(concat,h[s[i] - '0'])!;
  };
  return count_letters(concat)!;
};

@test
fn odd_letters_test() void = {
  assert(odd_letters(5) == 4);
  assert(odd_letters(33) == 0);
  assert(odd_letters(12) == 4);
  assert(odd_letters(204) == 7);
  assert(odd_letters(123) == 5);  
};

