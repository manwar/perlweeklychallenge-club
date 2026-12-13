module balanced_number;

import ch2;

fn void balanced_number_test() @test
{
  assert(ch2::balanced_number("11") == true);
  assert(ch2::balanced_number("4202") == true);
  assert(ch2::balanced_number("25") == false);
  assert(ch2::balanced_number("937186") == false);
  assert(ch2::balanced_number("998877") == true);
}

