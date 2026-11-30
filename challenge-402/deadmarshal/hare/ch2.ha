use fmt;
use strings;

type dir = (uint,uint);

fn circular_string_rotations(s:str,dirs:[]dir) str = {
  const b = strings::toutf8(s);
  const n = len(b):int;
  if(n == 0) return strings::dup("")!;

  let shift = 0i;
  for(let d .. dirs) {
    if(d.0 != 0) {
      shift -= d.1:int;
    } else {
      shift += d.1:int;
    };
  };
  shift = ((shift % n) + n) % n;
  const k = shift:size;
  return strings::concat(
    strings::fromutf8_unsafe(b[k..]),
    strings::fromutf8_unsafe(b[..k]),
  )!;
};

type testcase = struct {
  input:str,
  dirs:[]dir,
  expected:str,
};

@test
fn circular_string_rotations_test() void = {
  const cases = [
    testcase{input="hello",dirs=[(1,3),(0,3)],expected="hello"},
    testcase{input="abcd",dirs=[(1,6)],expected="cdab"},
    testcase{input="coding",dirs=[(0,4),(1,2)],expected="dingco"},
    testcase{input="planet",dirs=[(0,11),(1,4),(0,2)],
      expected="netpla"},
    testcase{input="z",dirs=[(0,5),(1,9)],expected="z"},
    testcase{input="jubilee",dirs=[(0,12),(1,3),(0,9)],
      expected="leejubi"},
  ];

  for(let c .. cases) {
    const got = circular_string_rotations(c.input,c.dirs);
    const ok = got == c.expected;
    if(!ok) {
      fmt::errorfln("FAIL: input={} got={} expected={}",
      c.input, got, c.expected)!;
    };
    free(got);
    assert(ok,
      "circular_string_rotations returned an unexpected result");
  };
};

