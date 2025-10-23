% База фактов о семье (Family facts in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(михаил).
male(олег).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, андрей).
parent(пётр, ольга).
parent(анна, андрей).
parent(анна, ольга).
parent(михаил, олег).
parent(татьяна, олег).

% Супруги (spouse/2)
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, анна).
spouse(анна, пётр).
spouse(михаил, татьяна).
spouse(татьяна, михаил).

% Правила

% Ребёнок
child(X, Y) :- parent(Y, X).

% Отношения (брат/сестра)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Брат
brother(X, Y) :- male(X), sibling(X, Y).

% Сестра
sister(X, Y) :- female(X), sibling(X, Y).

% Дедушка
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя
uncle(X, Z) :- male(X), parent(Y, Z), sibling(X, Y).

% Тётя
aunt(X, Z) :- female(X), parent(Y, Z), sibling(X, Y).