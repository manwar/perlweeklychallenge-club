-module(ch1).
-export([single_character_delta/2]).
-include_lib("eunit/include/eunit.hrl").

-spec single_character_delta(S,T) -> R when
    S :: string(),
    T :: string(),
    R :: boolean().
single_character_delta(S,T) ->
  case length(S) - length(T) of
    D when D < 0 -> single_character_delta(T,S);
    D when D > 1 -> false;
    D -> delta(S,T,D)
  end.

%% D is how much longer the first string is (0 or 1)
-spec delta(S,T,D) -> R when
    S :: string(),
    T :: string(),
    D :: 0..1,
    R :: boolean().
delta([C|S],[C|T],D) -> delta(S,T,D); % same head, keep going
delta([_|S],[_|T],0) -> S =:= T; % substitution
delta([_|S],T,1) -> S =:= T; % extra character in S
delta([],[],0) -> false. % identical strings

-ifdef(TEST).
single_character_delta_test_() ->
  [
   {"Example 1",
    ?_assertEqual(true,single_character_delta("ab","acb"))},
   {"Example 2",
    ?_assertEqual(true,single_character_delta("1203","1213"))},
   {"Example 3",
    ?_assertEqual(true,single_character_delta("a",""))},
   {"Example 4",
    ?_assertEqual(false,single_character_delta("cab","ad"))},
   {"Example 5",
    ?_assertEqual(false,single_character_delta("abc","abc"))}
  ].
-endif.

