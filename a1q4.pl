

fact(0, 1).

fact(N, Result) :-
    N > 0,
    N1 is N - 1,
    fact(N1, Previous),
    Result is N * Previous.
