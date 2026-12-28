module abbreviation_magic_test;

import ch1;

fn void abbreviation_magic_test() @test
{
  String[] tests = {"dig","internationalization","weekly",
    "perl","challenge"};
  String[] results = {"d1g","i18n","w4y","p2l","c7e"};
  foreach(i,t : tests)
  {
    assert(ch1::abbreviation_magic(tests[i]) == results[i]);
  }
}

