%Fact

male(john).
male(devid).
male(paul).

female(marry).
female(linda).
female(susan).

%Parent Realtionship

parent(john,marry).
parent(marry,devid).
parent(marry,susan).
parent(linda,john).
parent(paul,linda).

%Base Case :Parent Is An Ancestors

ancestor(X,Y):-parent(X,Y).

%Recursive Case :If X is Parent of Z And Z is ancestor of Y then X is also ancestor.

ancestor(X,Y):-parent(X,Z),parent(Z,Y).








%Rules