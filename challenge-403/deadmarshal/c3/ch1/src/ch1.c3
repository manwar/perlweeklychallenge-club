module ch1;

import std::collections;

fn usz? count_letters(Allocator allocator,String s)
{
  HashMap{char,usz} h;
  h.init(allocator);
  defer h.free();
  usz v,count;
  foreach(c : s)
  {
    if(@ok(h[c]))
    {
      v = h.get(c)!;
      h.set(c,v+1);
    }
    else
    {
      h.set(c,1);
    }
  }
  foreach(val : h.tvalues())
  {
    if(val % 2 != 0) count++;
  }
  return count;
}

fn usz? odd_letters(Allocator allocator,usz n)
{
  const String[10] H = {"zero","one","two","three","four",
    "five","six","seven","eight","nine"};
  String s = string::tformat("%d",n);
  DString ds;
  ds.init(allocator);
  defer ds.free();
  foreach(c : s) ds.append_string(H[c - '0']);
  return count_letters(allocator,ds.str_view())!;
}

