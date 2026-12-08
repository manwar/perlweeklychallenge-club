use fmt;
use strings;

fn balanced_number(s:str) bool = {
  let t = 0;
  let chars:[]u8 = strings::toutf8(s);
  for(let i = 0z; i < len(chars); i += 1) {
    t = (chars[i] - '0'):int - t;
  };
  return t == 0;
};

@test
fn balanced_number_test() void = {
  assert(balanced_number("11") == true);
  assert(balanced_number("4202") == true);
  assert(balanced_number("25") == false);
  assert(balanced_number("937186") == false);
  assert(balanced_number("998877") == true);
};

