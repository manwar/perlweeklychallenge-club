module ch1;

bool singleCharacterDelta(string s,string t)
{
  immutable m = s.length,n = t.length;
  if(m < n) return singleCharacterDelta(t,s);
  if(m-n > 1) return false;
  foreach(i;0..n)
  {
    if(s[i] != t[i])
    {
      if(m == n) return s[i+1..$] == t[i+1..$];
      return s[i+1..$] == t[i..$];
    }
  }
  return m == n+1;
}

unittest
{
  struct Case { string s, t; bool expected; }

  immutable Case[] tests = [
    {"ab","acb",true},
    {"1203","1213",true},
    {"a","",true},
    {"cab","ad",false},
    {"abc","abc",false},
    ];
  foreach (c; tests)
    assert(singleCharacterDelta(c.s, c.t) == c.expected,
	   c.s ~ " / " ~ c.t);
}

