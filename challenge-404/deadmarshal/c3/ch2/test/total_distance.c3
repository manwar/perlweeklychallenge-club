module total_distance;

import ch2;

fn void total_distance_test() @test
{
  assert(ch2::total_distance("top") == 9);
  assert(ch2::total_distance("reed") == 14);
  assert(ch2::total_distance("zap") == 29);
  assert(ch2::total_distance("qqq") == 0);
  assert(ch2::total_distance("wer") == 3);
  assert(ch2::total_distance("") == 0);
}

