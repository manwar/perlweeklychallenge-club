use strings;

fn substring_counter(s:str) size = {
  const b = strings::toutf8(s);
  let sum = 0z,run = 0z;
  for(let i = 0z; i < len(b); i += 1) {
    if(i > 0 && b[i] == b[i-1]) {
      run += 1;
    } else {
      run = 1;
    };
    sum += run;
  };
  return sum;
};

@test
fn substring_counter_test() void = {
  const tests:[]str = ["zzzz","abcd","xxyyxx","bbbabbb","m"];
  const results:[]size = [10,4,9,13,1];
  for(let i = 0z; i < len(tests); i += 1) {
    assert(substring_counter(tests[i]) == results[i]);
  };
};

