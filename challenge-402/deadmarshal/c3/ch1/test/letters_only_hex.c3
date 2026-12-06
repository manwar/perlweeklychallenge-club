module letters_only_hex;

import ch1;

fn void letters_only_hex_test() @test
{
  assert(ch1::letters_only_hex("16") == "IO");
  assert(ch1::letters_only_hex("10") == "A");
  assert(ch1::letters_only_hex("2748") == "ABC");
  assert(ch1::letters_only_hex("4098") == "");
}

