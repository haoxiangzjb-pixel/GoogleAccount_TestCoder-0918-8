% Факты: parent(Родитель, Ребенок)
parent(ivan, petr).
parent(ivan, anna).
parent(maria, petr).
parent(maria, anna).
parent(petr, olga).
parent(petr, dmitry).
parent(anna, alexey).

% Факты: male(Человек), female(Человек)
male(ivan).
male(petr).
male(dmitry).
male(alexey).

female(maria).
female(anna).
female(olga).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).
uncle(X, Y) :- brother(X, Z), parent(Z, Y).
aunt(X, Y) :- sister(X, Z), parent(Z, Y).
