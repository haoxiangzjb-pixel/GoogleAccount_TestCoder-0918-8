% База фактов Prolog о семье
% Родители
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, oleg).
parent(maria, svetlana).
parent(ivan, dmitry).
parent(ivan, ekaterina).
parent(oleg, alex).
parent(svetlana, nina).
parent(dmitry, boris).
parent(ekaterina, tatyana).

% Пол
male(petr).
male(ivan).
male(oleg).
male(dmitry).
male(alex).
male(boris).

female(anna).
female(maria).
female(svetlana).
female(ekaterina).
female(nina).
female(tatyana).

% Супруги
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, oleg).
spouse(oleg, maria).
spouse(ivan, ekaterina).
spouse(ekaterina, ivan).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).