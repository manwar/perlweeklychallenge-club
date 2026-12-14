module vowel_extractor;

import ch1;

fn void vowel_extractor_test() @test
{
  mem::@report_heap_allocs_in_scope()
  {
    String[] tests = {"algorithm","uoiea","rhythms","baaabaa","z"};
    String[] results = {"lgrthm","","rhythms","bb","z"};
    for(sz i = 0; i < tests.len; i++)
    {
      String ve = ch1::vowel_extractor(mem,tests[i]);
      defer ve.free(mem);
      assert(ve == results[i]);
    }
  };
}

