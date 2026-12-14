-module(ch2).
-export([total_distance/1]).
-include_lib("eunit/include/eunit.hrl").

-spec total_distance(S) -> R when
    S :: string(),
    R :: non_neg_integer().
total_distance(S) ->
  Keyboard = "qwertyuiopasdfghjklzxcvbnm",
  {_Prev,Sum} = lists:foldl(fun(E,{Prev,Sum}) -> 
				Idx = string:str(Keyboard,[E])-1,
				{Idx,Sum + abs(Prev - Idx)}
			    end,{0,0},S),
  Sum.

-ifdef(TEST).
total_distance_test_() ->
  [
   {"Example 1",?_assertEqual(9,total_distance("top"))},
   {"Example 2",?_assertEqual(14,total_distance("reed"))},
   {"Example 3",?_assertEqual(29,total_distance("zap"))},
   {"Example 4",?_assertEqual(0,total_distance("qqq"))},
   {"Example 5",?_assertEqual(3,total_distance("wer"))}
  ].
-endif.

