module circular_string_rotations;

import ch2;

fn void circular_string_rotations_test() @test
{
  int[2][2] d1 = {{1,3},{0,3}};
  int[2][1] d2 = {{1,6}};
  int[2][2] d3 = {{0,4},{1,2}};
  int[2][3] d4 = {{0,11},{1,4},{0,2}};
  int[2][2] d5 = {{0,5},{1,9}};
  int[2][3] d6 = {{0,12},{1,3},{0,9}};

  assert(ch2::circular_string_rotations("hello",&d1) == "hello");
  assert(ch2::circular_string_rotations("abcd",&d2) == "cdab");
  assert(ch2::circular_string_rotations("coding",&d3) == "dingco");
  assert(ch2::circular_string_rotations("planet",&d4) == "netpla");
  assert(ch2::circular_string_rotations("z",&d5) == "z");
  assert(ch2::circular_string_rotations("jubilee",&d6) == "leejubi");
}

