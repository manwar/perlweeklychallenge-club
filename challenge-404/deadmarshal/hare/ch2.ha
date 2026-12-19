use strings;

def KEYBOARD = "qwertyuiopasdfghjklzxcvbnm";

fn index_rune(s:str,target:rune) int = {
  let it = strings::iter(s);
  let i = 0;
  for(let r => strings::next(&it)) {
    if(r == target) return i;
    i += 1;
  };
  return -1;
};

fn abs(n:int) int = return if(n < 0) -n else n;

export fn total_distance(s:str) int = {
  let prev = 0, sum = 0;
  let it = strings::iter(s);
  for(let r => strings::next(&it)) {
    const idx = index_rune(KEYBOARD,r);
    sum += abs(prev - idx);
    prev = idx;
  };
  return sum;
};

@test
fn total_distance_test() void = {
  assert(total_distance("top") == 9);
  assert(total_distance("reed") == 14);
  assert(total_distance("zap") == 29);
  assert(total_distance("qqq") == 0);
  assert(total_distance("wer") == 3);
  assert(total_distance("") == 0);
};

