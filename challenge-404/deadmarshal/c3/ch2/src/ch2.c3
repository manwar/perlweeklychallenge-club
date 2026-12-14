module ch2;

import std::math;

const String KEYBOARD = "qwertyuiopasdfghjklzxcvbnm";

fn sz total_distance(String s)
{
  sz prev,sum;
  foreach(c : s)
  {
    sz idx = KEYBOARD.index_of_char(c)!!;
    sum += math::abs(prev - idx);
    prev = idx;
  }
  return sum;
}

