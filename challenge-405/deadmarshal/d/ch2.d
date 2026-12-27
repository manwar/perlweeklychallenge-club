module ch2;

size_t substringCounter(string s)
{
  size_t sum,run;
  foreach(i,c;s)
  {
    run = (i > 0 && c == s[i-1]) ? run + 1 : 1;
    sum += run;
  }
  return sum;
}

unittest
{
  struct Case {string input; size_t expected;}
  immutable Case[] tests = [
    {"zzzz",10},
    {"abcd",4},
    {"xxyyxx",9},
    {"bbbabbb",13},
    {"m",1},
    ];
  foreach(t; tests)
    assert(substringCounter(t.input) == t.expected,t.input);
}

