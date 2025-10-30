% Family facts in Prolog
% Gender facts
male(john).
male(mike).
male(david).
male(rob).
female(lisa).
female(ann).
female(mary).
female(jane).

% Parent-child relationships
parent(john, mike).
parent(john, mary).
parent(lisa, mike).
parent(lisa, mary).
parent(mike, rob).
parent(mike, jane).
parent(ann, rob).
parent(ann, jane).
parent(david, john).
parent(mary, ann).

% Derived relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).