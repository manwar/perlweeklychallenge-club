-module(ch1).
-export([vowel_extractor/1]).
-include_lib("eunit/include/eunit.hrl").

-spec is_vowel(C) -> R when
    C :: char(),
    R :: boolean().
is_vowel($a) -> true;
is_vowel($e) -> true;
is_vowel($i) -> true;
is_vowel($o) -> true;
is_vowel($u) -> true;
is_vowel($A) -> true;
is_vowel($E) -> true;
is_vowel($I) -> true;
is_vowel($O) -> true;
is_vowel($U) -> true;
is_vowel(_) -> false.

-spec vowel_extractor(S) -> R when
    S :: string(),
    R :: string().
vowel_extractor(S) ->
  [C || C <- S, not is_vowel(C)].

-ifdef(TEST).
vowel_extractor_test_() ->
  [
   {"Example 1",?_assertEqual("lgrthm",vowel_extractor("algorithm"))},
   {"Example 2",?_assertEqual("",vowel_extractor("uoiea"))},
   {"Example 3",?_assertEqual("rhythms",vowel_extractor("rhythms"))},
   {"Example 4",?_assertEqual("bb",vowel_extractor("baaabaa"))},
   {"Example 5",?_assertEqual("z",vowel_extractor("z"))}
  ].
-endif.

