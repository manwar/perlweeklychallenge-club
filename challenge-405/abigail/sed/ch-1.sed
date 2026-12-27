#!/opt/homebrew/bin/gsed

s/^([^;]*);\1$/false/
s/^([^;]*)[^;]?([^;]*);\1[^;]?\2$/true/
s/^([^;]*);([^;]*)$/false/
