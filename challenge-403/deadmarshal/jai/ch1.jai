Basic :: #import "Basic";
String :: #import "String";
Hash_Map :: #import "Extensions/Hash_Map";

count_letters :: (s:string) -> int {
  h:Hash_Map.Map(int,int);
  defer Hash_Map.deinit(*h);
  v,count:int;
  for s {
    v = Hash_Map.get(*h,it,0);
    Hash_Map.insert(*h,it,v+1);
  }
  using Hash_Map;
  for h {
    if it % 2 != 0 count += 1;
  }
  return count;
}

odd_letters :: (n:int) -> int {
  h :: string.["zero","one","two","three","four",
    "five","six","seven","eight","nine"];
  s := Basic.tprint("%",n);
  sb:Basic.String_Builder;
  defer Basic.free_buffers(*sb);
  for c:s Basic.append(*sb,h[c - #char "0"]);
  return count_letters(Basic.builder_to_string(*sb));
}

main :: () {
  Basic.print("%\n",odd_letters(5));
  Basic.print("%\n",odd_letters(33));
  Basic.print("%\n",odd_letters(12));
  Basic.print("%\n",odd_letters(204));
  Basic.print("%\n",odd_letters(123));
}

