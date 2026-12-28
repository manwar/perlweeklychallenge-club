-module(ch1).
-export([abbreviation_magic/1]).
-include_lib("eunit/include/eunit.hrl").

-spec abbreviation_magic(S) -> R when
    S :: string(),
    R :: string().
abbreviation_magic([F,_,_|_] = S) ->
  Last = lists:last(S),
  [F] ++ integer_to_list(length(S) - 2) ++ [Last];
abbreviation_magic(S) -> S.

-ifdef(TEST).
abbreviation_magic_test_() ->
  [
   {"Example 1",?_assertEqual("d1g",abbreviation_magic("dig"))},
   {"Example 2",
    ?_assertEqual("i18n",abbreviation_magic("internationalization"))},
   {"Example 3",?_assertEqual("w4y",abbreviation_magic("weekly"))},
   {"Example 4",?_assertEqual("p2l",abbreviation_magic("perl"))},
   {"Example 5",?_assertEqual("c7e",abbreviation_magic("challenge"))}
  ].
-endif.

