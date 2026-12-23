1  D = 0 : D2 = 2
3  home
4  input "SELECT SPEED FROM 1 TO 255 " ; SP : SPEED= SP
5  let X = 10 : let Y = 12
6  let X2 = 30 : let Y = 12
7  dim P1 ( 40 , 24 )
10  let K = PEEK( 49152 )
20  if K = 215 then D = 3
25  if D = 3 then Y = Y - 1
30  if K = 193 then D = 0
35  if D = 0 then X = X - 1
40  if K = 211 then D = 2
45  if D = 2 then Y = Y + 1
50  if K = 196 then D = 1
53  if D = 1 then X = X + 1
55  if X < 1 or Y < 1 or X > 39 or Y > 23 then goto 500
60  htab X
70  vtab Y
77  if P1 ( X , Y ) = 1 then goto 500
80  print "\u0436"
85  P1 ( X , Y ) = 1
90  goto 10
500  home : ? "GAME OVER:("