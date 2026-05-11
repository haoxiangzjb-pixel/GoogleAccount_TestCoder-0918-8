% Факты о родителях
parent(ivan, maria).
parent(ivan, petr).
parent(anna, maria).
parent(anna, petr).
parent(petr, olga).
parent(petr, ivan_jr).
parent(elena, olga).
parent(elena, ivan_jr).
parent(maria, sidor).

% Факты о поле
male(ivan).
male(petr).
male(ivan_jr).
male(sidor).

female(anna).
female(maria).
female(olga).
female(elena).

% Правила для определения отношений
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).

brother(X, Y) :- parent(Z, X), parent(Z, Y), male(X), X \= Y.
sister(X, Y) :- parent(Z, X), parent(Z, Y), female(X), X \= Y.

uncle(X, Y) :- brother(X, Z), parent(Z, Y).
aunt(X, Y) :- sister(X, Z), parent(Z, Y).
