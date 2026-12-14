#!/opt/homebrew/bin/gsed

s/([0-9])([0-9])/\1x\2y/g
s/([0-9])$/\1x/

s/0x//g
s/1x/x/g
s/2x/xx/g
s/3x/xxx/g
s/4x/xxxx/g
s/5x/xxxxx/g
s/6x/xxxxxx/g
s/7x/xxxxxxx/g
s/8x/xxxxxxxx/g
s/9x/xxxxxxxxx/g

s/0y//g
s/1y/y/g
s/2y/yy/g
s/3y/yyy/g
s/4y/yyyy/g
s/5y/yyyyy/g
s/6y/yyyyyy/g
s/7y/yyyyyyy/g
s/8y/yyyyyyyy/g
s/9y/yyyyyyyyy/g

:x s/xy|yx//g; tx;

s/^..*$/false/
s/^$/true/
