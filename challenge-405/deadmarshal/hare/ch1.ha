use bytes;
use strings;

fn single_character_delta(s:str,t:str) bool = {
  const a = strings::toutf8(s),b = strings::toutf8(t);
  const m = len(s),n = len(t);
  if(m < n) return single_character_delta(t,s);
  if(m-n > 1) return false;
  for(let i = 0z; i < n; i += 1) {
    if(a[i] != b[i]) {
      if(m == n) {
	return bytes::equal(a[i+1..],b[i+1..]);
      };
      return bytes::equal(a[i+1..],b[i..]);
    };
  };
  return m == n + 1;
};

@test
fn single_character_delta_test() void = {
  const tests:[][]str = [["ab","acb"],["1203","1213"],
    ["a",""],["cab","ad"],["abc","abc"]];
  const results = [true,true,true,false,false];
  for(let i = 0z; i < len(tests); i += 1) {
    assert(single_character_delta(tests[i][0],
    tests[i][1])== results[i]);
  };
};

