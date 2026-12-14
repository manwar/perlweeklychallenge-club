#!/opt/homebrew/bin/gsed

#
# Replace digits with their English names -- duplicates omitted
#
s/0/zero/g; s/1/one/g; s/2/two/g; s/3/thr/g;   s/4/four/g
s/5/five/g; s/6/six/g; s/7/svn/g; s/8/eight/g; s/9/ie/g

#
# Repeatedly remove duplicate letters
#
:x s/(.)(.*)\1/\2/; tx

#
# There are no more than 16 different letters in the English words 
# for the numbers 0 to 9.
#
s/.{16}/16/; t; s/.{15}/15/; t; s/.{14}/14/; t; s/.{13}/13/; t
s/.{12}/12/; t; s/.{11}/11/; t; s/.{10}/10/; t; s/.{9}/9/;   t
s/.{8}/8/;   t; s/.{7}/7/;   t; s/.{6}/6/;   t; s/.{5}/5/;   t
s/.{4}/4/;   t; s/.{3}/3/;   t; s/.{2}/2/;   t; s/.{1}/1/;   t
s/.{0}/0/;   t
