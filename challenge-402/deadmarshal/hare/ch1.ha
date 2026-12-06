use fmt;
use strconv;
use strings;

fn letters_only_hex(s:str) str = {
  let m = match(strconv::stoi(s)) {
    case let n:int => yield n;
    case => return strings::dup("")!;
  };

  if(m < 0) {
    return strings::dup("")!;
  };

  let buf:[16]u8 = [0...];
  let i = len(buf);
  for(true) {
    const d = m % 16;
    m /= 16;
    i -= 1;
    buf[i] = switch(d) {
      case 0 => yield 'O':u8;
      case 1 => yield 'I':u8;
      case 10,11,12,13,14,15 =>
        yield ('A':u8) + (d - 10):u8;
      case =>
        return strings::dup("")!;
    };
    if(m == 0) break;
  };
  return strings::dup(strings::fromutf8_unsafe(buf[i..]))!;
};

type testcase = struct {
  input:str,
  expected:str,
};

@test
fn letters_only_hex_test() void = {
  const cases = [
    testcase{input="16",expected="IO"},
    testcase{input="10",expected="A"},
    testcase{input="2748",expected="ABC"},
    testcase{input="4098",expected=""}
  ];
  for(let c .. cases) {
    const got = letters_only_hex(c.input);
    const ok = got == c.expected;
    if(!ok) {
      fmt::errorfln("FAIL: input={} got={} expected={}",
      c.input,got,c.expected)!;
    };
    free(got);
    assert(ok,"letters_only_hex returned an unexpected result.");
  };
};

