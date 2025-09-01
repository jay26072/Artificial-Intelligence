% 5.Define arithmetic operations using recursive logic (e.g., addition, factorial)
% --- Addition ---

% add(X, Y, Z) :- Z = X + Y, defined recursively
add(0, Y, Y).
add(X, Y, Z) :-
    X > 0,
    X1 is X - 1,
    add(X1, Y, Z1),
    Z is Z1 + 1.


% --- Factorial ---

% factorial(N, F) :- F = N! computed recursively
factorial(0, 1).
factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.
