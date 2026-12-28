use fmt;
use strings;

fn abbreviation_magic(s:str) (str | nomem) = {
  const b = strings::toutf8(s);
  const n = len(b);
  if(n < 2) return strings::dup(s);
  return fmt::asprintf("{}{}{}",b[0]:rune,n-2,b[n-1]:rune);
};

@test
fn abbreviation_magic_test() void = {
  const tests = ["dig","internationalization","weekly",
    "perl","challenge"];
  const results = ["d1g","i18n","w4y","p2l","c7e"];
  for(let i = 0z; i < len(tests); i += 1) {
    const res = abbreviation_magic(tests[i])!;
    defer free(res);
    assert(res == results[i]);
  };
};

