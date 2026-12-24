1  D = 0 : D2 = 2
3  home
4  input "SELECT SPEED FROM 1 TO 255 " ; SP : SPEED= SP
5  let X = 10 : let Y = 12
6  let X2 = 30 : let Y2 = 12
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
90  dim P2 ( 40 , 24 )
100  let K2 = PEEK( 49152 )
110  if K2 = 138 then D2 = 3
120  if D2 = 3 then Y = Y - 1
130  if K2 = 136 then D2 = 0
140  if D2 = 0 then X2 = X2 - 1
150  if K2 = 139 then D2 = 2
160  if D2 = 2 then Y2 = Y2 + 1
170  if K2 = 149 then D2 = 1
180  if D2 = 1 then X2 = X2 + 1
190  if X < 1 or Y < 1 or X > 39 or Y > 23 then goto 500
200  htab X2
210  vtab Y2
220  if P2 ( X2 , Y2 ) = 1 then goto 500
230  print "+"
240  P2 ( X2 , Y2 ) = 1
250  goto 10
500  home : ? "GAME OVER:("