-module(ch1).
-export([odd_letters/1]).
-include_lib("eunit/include/eunit.hrl").

-spec count_letters(S) -> R when
    S :: string(),
    R :: non_neg_integer().
count_letters(S) ->
  M = lists:foldl(fun(C,Acc) ->
		      maps:update_with(C,fun(N) -> N + 1 end,1,Acc)
		  end,#{},S),
  length(lists:filter(fun(E) -> E rem 2 =:= 1 end,maps:values(M))).

-spec odd_letters(N) -> R when
    N :: non_neg_integer(),
    R :: non_neg_integer().
odd_letters(N) ->
  M = #{0 => "zero",1 => "one",2 => "two",3 => "three",4 => "four",
	5 => "five",6 => "six",7 => "seven",8 => "eight",9 => "nine"},
  Str = lists:concat([maps:get(E - $0,M) || E <- integer_to_list(N)]),
  count_letters(Str).

-ifdef(TEST).
odd_letters_test_() ->
  [
   {"Example 1",?_assertEqual(4,odd_letters(5))},
   {"Example 2",?_assertEqual(0,odd_letters(33))},
   {"Example 3",?_assertEqual(4,odd_letters(12))},
   {"Example 4",?_assertEqual(7,odd_letters(204))},
   {"Example 5",?_assertEqual(5,odd_letters(123))}
  ].
-endif.

