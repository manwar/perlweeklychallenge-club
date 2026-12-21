-module(ch2).
-export([substring_counter/1]).
-include_lib("eunit/include/eunit.hrl").

group([]) -> [];
group([H|T]) -> 
  {Same,Rest} = lists:splitwith(fun(C) -> C =:= H end,T),
  [[H|Same]|group(Rest)].

-spec substring_counter(S) -> R when
    S :: string(),
    R :: non_neg_integer().
substring_counter(S) ->
  lists:sum([length(G) * (length(G)+1) div 2 || G <- group(S)]).

-ifdef(TEST).
substring_counter__test_() ->
  [
   {"Example 1",?_assertEqual(10,substring_counter("zzzz"))},
   {"Example 2",?_assertEqual(4,substring_counter("abcd"))},
   {"Example 3",?_assertEqual(9,substring_counter("xxyyxx"))},
   {"Example 4",?_assertEqual(13,substring_counter("bbbabbb"))},
   {"Example 5",?_assertEqual(1,substring_counter("m"))}
  ].
-endif.

