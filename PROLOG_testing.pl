likes(mary, X) % X = sue
likes(john, X) % X = mary
likes(mary, john) % false

f(0,X). % X = 1
f(5,X). % X = 5
f(25,X). % X = 5

f1(0,X). % X = 1
f1(5,X). % X = 5
f1(25,X). % X = 5

speaks(mary, X) % X = russian
speaks(allen, X) % X = russian
speaks(bob, X) % X = english

talkswith(mary, allen) % true
talkswith(mary, bob) % true
talkswith(bob, allen) % false

factorial(12, X) % X = 479001600
factorial(5, X) % X = 120
factorial(3, X) % X = 6

fib(25, X) % X = 121393
fib(4, X) % X = 5
fib(0, X) % X = 1

member(1,[2,3]) % false
member(X,[2,I]). % X = 2 ; I = X
member(X, [y,z,2,4]) % X = y ; X = z ; X = 2 ; X = 4

append([1,2,3],7,X) % X = [1,2,3|7]
append([1,2,3,6,7],[1,2],X) % X = [1,2,3,6,7,1,2]
append([],[1,2,5],X) % X = [1,2,5]

bsort([3,4,1,9],L) % L = [1,3,4,9]
bsort([5,5,1,98,7,0],L) % L = [0,1,5,5,7,98]
bsort([5,5.05,1,98,7.6,0.9],L) % L = [0.9,1,5,5.05,7.6,98]