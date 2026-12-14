% likes(X,Y) - establishes if X likes Y
likes(john, mary).
likes(mary, sue).
likes(mary, tom).

% Explicit definition 1: f(x) = if x=0 then 1 else 5
f(0,1).
f(X,5) :- X>0.

% f(x) cut version:
f1(0,1) :-!.
f1(_,5) :-!.

% Explicit definition 2: f(x) = 2*x
g(X,Y) :- Y is 2*X.

% speaks(X,Y) - establishes the language(Y) X speaks.
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

% talkswith(X,Y) - evaluates if Person1 can speak with Person2
talkswith(Person1, Person2):- speaks(Person1, L),
    speaks(Person2, L), Person1\=Person2.

% Recursive definition 1: fact(n) = if n=0 then 1 else n*fact(n-1)
% 	evalues the factorial of X 
factorial(0,1).
factorial(N, Result) :- N>0,
    M is N-1, factorial(M, Result2), 
    Result is N*Result2.
% Recursive definition 2: fib(n) = if n=0 then 1 else if n=1 then 1 else
% 	fib(n-1) + fib(n-2)
fib(0,1).
fib(1,1).
fib(X, R) :- Y is X-1, Z is X-2,
    fib(Y, R2),fib(Z, R3), 
    R is R2+R3.

% member - attempts to unify X with an element of the list (Y)
member(X, [X|_]).
member(X, [_|Y]) :- member(X,Y).

% append - returns a list that adds Y to the end of [H|T]
append([], X, X).
append([H|T], Y, [H|Z]):- append(T, Y, Z).

% bsort performs the bubble sort algorithm on a list. 
% 	Returns a sorted list from least to greatest
bsort(L,S):- append(U,[A,B|V],L), B<A, !, append(U,[B,A|V], M), bsort(M,S).
bsort(L,L).
