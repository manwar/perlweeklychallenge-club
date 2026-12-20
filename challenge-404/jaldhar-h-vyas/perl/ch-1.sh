#!/bin/sh

perl -E '$_=@ARGV[0];s/[aeiou]//g;say' "$@"
