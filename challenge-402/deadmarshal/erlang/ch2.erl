-module(ch2).
-export([circular_string_rotations/2]).
-include_lib("eunit/include/eunit.hrl").

circular_string_rotations(Str,Dirs) ->
  N = length(Str),
  Net = lists:foldl(fun([0,A],Acc) -> Acc + A;
		       ([1,A],Acc) -> Acc - A
		    end,0,Dirs),
  Shift = ((Net rem N) + N) rem N,
  {Head,Tail} = lists:split(Shift,Str),
  Tail ++ Head.

-ifdef(TEST).
circular_string_rotations_test_() ->
  [
   {"Example 1",?_assertEqual("hello",
			      circular_string_rotations(
				"hello",
				[[1,3],[0,3]]))},
   {"Example 2",?_assertEqual("cdab",
			      circular_string_rotations(
				"abcd",
				[[1,6]]))},
   {"Example 3",?_assertEqual("dingco",
			      circular_string_rotations(
				"coding",
				[[0,4],[1,2]]))},
   {"Example 4",?_assertEqual("netpla",
			      circular_string_rotations(
				"planet",
				[[0,11],[1,4],[0,2]]))},
   {"Example 5",?_assertEqual("z",
			      circular_string_rotations(
				"z",
				[[0,5],[1,9]]))},
   {"Example 6",?_assertEqual("leejubi",
			      circular_string_rotations(
				"jubilee",
				[[0,12],[1,3],[0,9]]))}
  ].
-endif.

