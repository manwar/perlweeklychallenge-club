module ch2;

fn String circular_string_rotations(String str,int[2][] dirs)
{
  long n = str.len;
  if(n == 0) return str;

  long shift = 0;
  foreach(d : dirs)
  {
    if(d[0] != 0) 
    {
      shift -= d[1];
    }
    else
    {
      shift += d[1];
    }
  }
  shift = ((shift % n) + n) % n;
  return str[shift..].tconcat(str[:shift]);
}

