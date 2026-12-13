module ch2;

fn bool balanced_number(String s)
{
  usz t;
  foreach(c : s) t = c - t;
  return t == 0;
}

