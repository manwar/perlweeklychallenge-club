#!/bin/sh

raku -e '(S:g/<[aeiou]>// given @*ARGS[0]).say' "$@"
