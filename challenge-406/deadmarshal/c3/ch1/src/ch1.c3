module ch1;

fn String abbreviation_magic(String s)
{
  sz n = s.len;
  if(n < 2) return s;
  return string::tformat("%c%d%c",s[0],n-2,s[^1]);
}

