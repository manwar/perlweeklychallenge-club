import std.stdio;
import std.conv:to;

string abbreviationMagic(string s)
{
  immutable n = s.length;
  if(n < 2) return s;
  return s[0..1] ~ (n-2).to!string ~ s[$-1..$];
}

unittest
{
  import std.format:format;
  static struct TestCase
  {
    string name,input,want;
  }
  immutable TestCase[] tests = [
    {"example1","dig","d1g"},
    {"example 2","internationalization","i18n"},
    {"example3","weekly","w4y"},
    {"example 4","perl","p2l"},
    {"example 5","challenge","c7e"},
    ];

  foreach (tc;tests)
  {
    immutable got = abbreviationMagic(tc.input);
    assert(got == tc.want,
	   format!"%s: abbreviationMagic(%(%s%)) = %s, want %s"(
	     tc.name, [tc.input], got, tc.want));
  }
}

