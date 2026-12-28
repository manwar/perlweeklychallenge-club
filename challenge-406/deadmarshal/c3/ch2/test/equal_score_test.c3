module equal_score_test;

import ch2;

fn void equal_score_test() @test
{
  String[] tests = {"aa","az","fcba","aaaa","abed"};
  bool[] results = {true,false,true,true,false};
  foreach(i,t : tests)
  {
    assert(ch2::equal_score(tests[i]) == results[i]);
  }
}

