int score(char c)
{
  return c - 'a' + 1;
}

bool equalScore(string s)
{
  int total = 0;
  foreach(char c;s) total += score(c);
  int left = 0;
  foreach(char c;s)
  {
    left += score(c);
    if(2 * left == total) return true;
  }
  return false;
}

unittest
{
  import std.format : format;

  static struct TestCase
  {
    string name, input;
    bool want;
  }

  immutable TestCase[] tests = [
    {"example 1","aa",true},
    {"example 2","az",false},
    {"example 3","fcba",true},
    {"example 4","aaaa",true},
    {"example 5","abed",false},
    ];

  foreach (tc;tests)
  {
    immutable got = equalScore(tc.input);
    assert(got == tc.want,
	   format!"%s: equalScore(%(%s%)) = %s, want %s"(
	     tc.name, [tc.input], got, tc.want));
  }
}

