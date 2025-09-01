%Insert An Element

insert_head(X,L,[X|L]).
insert_tail(X,L,R):-append(L,[X],R).