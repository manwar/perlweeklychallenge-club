module ch1;

import std.regex:regex,replaceAll;

string vowelExtractor(string s)
{
  return s.replaceAll(regex("[aeiou]","i"),"");
}

unittest
{
  assert(vowelExtractor("algorithm") == "lgrthm");
  assert(vowelExtractor("uoiea") == "");
  assert(vowelExtractor("rhythms") == "rhythms");
  assert(vowelExtractor("baaabaa") == "bb");
  assert(vowelExtractor("z") == "z");
}

