module odd_letters;

import ch1;

fn void odd_letters_test() @test
{
  mem::@report_heap_allocs_in_scope()
  {
    assert(ch1::odd_letters(mem,5)!! == 4);
    assert(ch1::odd_letters(mem,33)!! == 0);
    assert(ch1::odd_letters(mem,12)!! == 4);
    assert(ch1::odd_letters(mem,204)!! == 7);
    assert(ch1::odd_letters(mem,123)!! == 5);
  };
}

