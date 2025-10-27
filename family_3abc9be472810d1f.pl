% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(catherine).
female(diana).
female(elena).

% Родители (parent/2: parent(родитель, ребенок))
parent(alex, bob).
parent(alex, catherine).
parent(anna, bob).
parent(anna, catherine).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, edward).
parent(diana, edward).

% Браки (married/2)
married(alex, anna).
married(anna, alex).
married(bob, beth).
married(beth, bob).
married(charlie, diana).
married(diana, charlie).

% Правила (Rules)

% Отец (father/2: father(отец, ребенок))
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% Мать (mother/2: mother(мать, ребенок))
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% Ребенок (child/2: child(ребенок, родитель))
child(Child, Parent) :-
    parent(Parent, Child).

% Сын (son/2: son(сын, родитель))
son(Son, Parent) :-
    male(Son),
    parent(Parent, Son).

% Дочь (daughter/2: daughter(дочь, родитель))
daughter(Daughter, Parent) :-
    female(Daughter),
    parent(Parent, Daughter).

% Брат (brother/2: brother(брат, человек))
brother(Brother, Person) :-
    male(Brother),
    Brother \= Person,
    parent(Parent, Brother),
    parent(Parent, Person).

% Сестра (sister/2: sister(сестра, человек))
sister(Sister, Person) :-
    female(Sister),
    Sister \= Person,
    parent(Parent, Sister),
    parent(Parent, Person).

% Дедушка (grandfather/2: grandfather(дедушка, внук/внучка))
grandfather(Grandfather, Grandchild) :-
    male(Grandfather),
    parent(Grandfather, Parent),
    parent(Parent, Grandchild).

% Бабушка (grandmother/2: grandmother(бабушка, внук/внучка))
grandmother(Grandmother, Grandchild) :-
    female(Grandmother),
    parent(Grandmother, Parent),
    parent(Parent, Grandchild).

% Дядя (uncle/2: uncle(дядя, племянник/племянница))
uncle(Uncle, NieceNephew) :-
    male(Uncle),
    parent(Parent, NieceNephew),
    sibling(Uncle, Parent).

% Тетя (aunt/2: aunt(тетя, племянник/племянница))
aunt(Aunt, NieceNephew) :-
    female(Aunt),
    parent(Parent, NieceNephew),
    sibling(Aunt, Parent).

% Брат или сестра (sibling/2)
sibling(X, Y) :-
    parent(Parent, X),
    parent(Parent, Y),
    X \= Y.

% Родственник (relative/2)
relative(X, Y) :-
    parent(X, Y);
    parent(Y, X);
    sibling(X, Y);
    grandparent(X, Y);
    grandchild(X, Y).

% Бабушка или дедушка (grandparent/2)
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Внук или внучка (grandchild/2)
grandchild(X, Y) :-
    parent(Y, Z),
    parent(Z, X).