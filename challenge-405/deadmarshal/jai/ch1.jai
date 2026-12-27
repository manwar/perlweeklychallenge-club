Basic :: #import "Basic";
String :: #import "String";

single_character_delta :: (s,t:string) -> bool {
  m,n := s.count,t.count;
  if m < n return single_character_delta(t,s);
  if m - n > 1 return false;
  for i: 0..t.count-1 {
    if(s[i] != t[i]) {
      if m == n return String.slice(s,i+1,m) == String.slice(t,i+1,n);
      return String.slice(s,i+1,m) == String.slice(t,i,n);
    }
  }
  return m == n+1;
}

main :: () {
  Test_Case :: struct {
    s,t:string;
    expected:bool;
  }
  tests := Test_Case.[
    .{"ab","acb",true},
    .{"1203","1213",true},
    .{"a","",true},
    .{"cab","ad",false},
    .{"abc","abc",false},
  ];

  for tests {
    Basic.assert(single_character_delta(it.s,it.t) == it.expected,
                 "Failed for '%' and '%'",it.s,it.t);
  }
}

