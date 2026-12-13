-module(ch1).
-export([letters_only_hex/1]).
-include_lib("eunit/include/eunit.hrl").

letters_only_hex(S) ->
  Hex = integer_to_list(list_to_integer(S),16),
  case lists:any(fun(C) -> C >= $2 andalso C =< $9 end,Hex) of
    true -> "";
    false -> lists:map(fun($1) -> $I; ($0) -> $O; (C) -> C end, Hex)
  end.

-ifdef(TEST).
letters_only_hex_test_() ->
  [
   {"Example 1",?_assertEqual("IO",letters_only_hex("16"))},
   {"Example 2",?_assertEqual("A",letters_only_hex("10"))},
   {"Example 3",?_assertEqual("ABC",letters_only_hex("2748"))},
   {"Example 4",?_assertEqual("",letters_only_hex("4098"))}
  ].
-endif.

