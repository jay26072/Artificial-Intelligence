%Facts

male(john).
male(david).
male(paul).

female(mary).
female(linda).
female(susan).

parent(john,david).
parent(john,mary).
parent(mary,linda).
parent(linda,susan).
parent(linda,david).


%Rules

child(X,Y):-parent(Y,X).

sibling(X,Y):-parent(Z,X),parent(Z,Y).

grandparent(X,Z):-parent(X,Y),parent(Y,Z).