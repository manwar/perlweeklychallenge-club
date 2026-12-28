-module(ch2).
-export([equal_score/1]).
-include_lib("eunit/include/eunit.hrl").

-spec equal_score(S) -> R when
    S :: string(),
    R :: boolean().
equal_score(S) ->
  Scores = [C - $a + 1 || C <- S],
  split(Scores,0,lists:sum(Scores)).

-spec split(Scores,Left,Total) -> R when
    Scores :: [1..26],
    Left :: non_neg_integer(),
    Total :: non_neg_integer(),
    R :: boolean().
split([X,Y|Rest],Left,Total) ->
  NewLeft = Left + X,
  2 * NewLeft =:= Total orelse split([Y|Rest],NewLeft,Total);
split(_,_,_) -> false.

-ifdef(TEST).
equal_score_test_() ->
  [
   {"Example ",?_assertEqual(true,equal_score("aa"))},
   {"Example ",?_assertEqual(false,equal_score("az"))},
   {"Example ",?_assertEqual(true,equal_score("fcba"))},
   {"Example ",?_assertEqual(true,equal_score("aaaa"))},
   {"Example ",?_assertEqual(false,equal_score("abed"))}
  ].
-endif.

