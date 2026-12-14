module ch1;

fn bool is_vowel(char c)
{
  switch(ascii::to_lower(c))
  {
    case 'a':
    case 'e':
    case 'i':
    case 'o':
    case 'u':
      return true;
    default:
      return false;
  }
}

fn String vowel_extractor(Allocator allocator,String s)
{
  DString ret;
  ret.init(allocator);
  defer ret.free();
  foreach(c : s) if(!is_vowel(c)) ret.append_char(c);
  return ret.copy_str(allocator);
}

