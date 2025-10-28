% База фактов Prolog о семье
% Родственные отношения

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(алексей).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).

% Родители
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, сергей).
parent(пётр, екатерина).
parent(анна, сергей).
parent(анна, екатерина).
parent(андрей, алексей).
parent(татьяна, алексей).

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикат для определения ребенка
child(Child, Parent) :- parent(Parent, Child).

% Предикат для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для определения брата
brother(Brother, Person) :- male(Brother), sibling(Brother, Person).

% Предикат для определения сестры
sister(Sister, Person) :- female(Sister), sibling(Sister, Person).

% Предикат для определения дедушки
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).

% Предикат для определения бабушки
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).