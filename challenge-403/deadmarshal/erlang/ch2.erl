-module(ch2).
-export([balanced_number/1]).
-include_lib("eunit/include/eunit.hrl").

-spec balanced_number(S) -> R when
    S :: string(),
    R :: boolean().
balanced_number(S) ->
  Res = lists:foldl(fun(E,Acc) -> E - Acc end,0,S),
  Res =:= 0.

-ifdef(TEST).
balanced_number_test_() ->
  [
   {"Example ",?_assertEqual(true,balanced_number("11"))},
   {"Example ",?_assertEqual(true,balanced_number("4202"))},
   {"Example ",?_assertEqual(false,balanced_number("25"))},
   {"Example ",?_assertEqual(false,balanced_number("937186"))},
   {"Example ",?_assertEqual(true,balanced_number("998877"))}   
  ].
-endif.

