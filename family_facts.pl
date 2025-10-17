% Family facts database in Prolog

% Parents and their children
parent(alex, bob).
parent(alex, claire).
parent(mary, bob).
parent(mary, claire).
parent(bob, david).
parent(bob, emma).
parent(claire, frank).
parent(claire, grace).

% Gender facts
male(alex).
female(mary).
male(bob).
female(claire).
male(david).
female(emma).
male(frank).
female(grace).

% Spouse relationships
spouse(alex, mary).
spouse(mary, alex).
spouse(bob, lisa).
spouse(lisa, bob).
spouse(claire, john).
spouse(john, claire).

% Additional parent facts for completeness
parent(lisa, david).
parent(lisa, emma).
parent(john, frank).
parent(john, grace).

% Grandparent relationships (derived from parent relationships)
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Sibling relationships
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Uncle/Aunt relationships
uncle(X, Y) :- male(X), parent(Z, Y), sibling(X, Z).
aunt(X, Y) :- female(X), parent(Z, Y), sibling(X, Z).