%Facts

male(rajkapoor).
male(rishikapoor).
male(ranbirkapoor).


female(madhubala).
female(nitukapoor).
female(aliabhatt).


parent(rajkapoor,rishikapoor).
parent(rajkapoor,randhirkapoor).
parent(rishikapoor,ranbirkapoor).
parent(nitukapoor,ranbirkapoor).
parent(ranbirkapoor,raha).


%Rules

% X is child of Y.
child(X,Y):-parent(Y,X).

% X,Y same Parent
sibling(X,Y):-parent(Z,X),parent(Z,Y).

% X is Grandparent of Z
grandparent(X,Z):-parent(X,Y),parent(Y,Z).




