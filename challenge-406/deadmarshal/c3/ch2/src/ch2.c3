module ch2;

fn bool equal_score(String s)
{
  sz total;
  foreach(c : s) total += (sz)c - 'a' + 1;
  sz left;
  foreach(c:s)
  {
    left += (sz)c - 'a' + 1;
    if(2 * left == total) return true;
  }
  return false;
}

