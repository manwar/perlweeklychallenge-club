use strings;

fn score(c:u8) int = c:int - 'a':u32:int + 1;

fn equal_score(s:str) bool = {
  const b = strings::toutf8(s);
  let total = 0;
  for(let c..b){
    total += score(c);
  };
  let left = 0;
  for(let c..b){
    left += score(c);
    if(2 * left == total) return true;
  };
  return false;
};

@test
fn equal_score_test() void = {
  const tests = ["aa","az","fcba","aaaa","abed"];
  const results = [true,false,true,true,false];
  for(let i = 0z; i < len(tests); i += 1){
    assert(equal_score(tests[i]) == results[i]);
  };
};

