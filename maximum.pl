% 7.Create a list-based program to find the maximum of a list.

% Base case: the maximum of a single-element list is the element itself.
max_list([X], X).

% Recursive case: compare head with the max of the tail.
max_list([H|T], Max) :-
    max_list(T, MaxTail),
    Max is max(H, MaxTail).
