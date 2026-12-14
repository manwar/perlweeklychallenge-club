import std.algorithm:map,sum;
import std.math:abs;
import std.range:chain,dropOne,only,zip;
import std.string:indexOf;

private enum keyboard = "qwertyuiopasdfghjklzxcvbnm";

long totalDistance(string s) pure @safe
{
  auto positions = chain(only(0L),
			 s.map!(c => long(keyboard.indexOf(c))));
  return zip(positions,positions.dropOne)
    .map!(pair => abs(pair[1] - pair[0]))
    .sum;
}

unittest
{
  assert(totalDistance("top") == 9);
  assert(totalDistance("reed") == 14);
  assert(totalDistance("zap") == 29);
  assert(totalDistance("qqq") == 0);
  assert(totalDistance("wer") == 3);
}

