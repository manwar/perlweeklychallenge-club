use memio;
use io;
use strings;
use encoding::utf8;

fn is_vowel(r:rune) bool = {
  switch(r) {
  case 'a','e','i','o','u',
  'A','E','I','O','U' => return true;
  case => return false;
  };
};

export fn vowel_extractor(s:str) str = {
  let sb = memio::dynamic();
  defer io::close(&sb)!;

  let it = strings::iter(s);
  for(true) {
    const r = match(strings::next(&it)) {
    case let r:rune => yield r;
    case done => break;
    };
    if(!is_vowel(r)) {
      io::write(&sb,utf8::encoderune(r))!;
    };
  };
  return strings::dup(memio::string(&sb)!)!;
};

@test
fn vowel_extractor_test() void = {
  const tests = ["algorithm","uoiea","rhythms","baaabaa","z"];
  const results = ["lgrthm","","rhythms","bb","z"];
  for(let i = 0z; i < len(tests); i += 1) {
    const ve = vowel_extractor(tests[i]);
    defer free(ve);
    assert(ve == results[i]);
  };
};

