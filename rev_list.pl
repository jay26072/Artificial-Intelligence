% 8.Use lists to reverse elements and query the reversed list.

% Base case: the reverse of an empty list is an empty list.
reverse_list([], []).

% Recursive case: reverse the tail, then append the head at the end.
reverse_list([H|T], Reversed) :-
    reverse_list(T, RevT),
    append(RevT, [H], Reversed).
