module ch1;

fn String letters_only_hex(String s)
{
  ulong n = 0;
  foreach(c : s)
  {
    if(c < '0' || c > '9') return "";
    n = n * 10 + (ulong)(c - '0');
  }

  char[16] buf;
  usz pos = buf.len;
  do
  {
    uint d = (uint)(n % 16);
    n /= 16;
    char ch;
    switch(d)
    {
      case 0: ch = 'O';
      case 1: ch = 'I';
      case 10..15: ch = (char)('A' + d - 10);
      default: return "";
    }
    buf[--pos] = ch;
  }
  while(n > 0);
  return ((String)buf[pos..]).tcopy();
}

