% База фактов Prolog о семье
% Отношения родитель-ребенок
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, ekaterina).
parent(maria, alexei).
parent(ivan, olga).
parent(ivan, dmitri).
parent(ekaterina, svetlana).
parent(alex, andrey).

% Отношения муж-жена
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, alex).
spouse(alex, maria).
spouse(ivan, natalia).
spouse(natalia, ivan).

% Пол
male(petr).
male(ivan).
male(alex).
male(alexei).
male(dmitri).
male(andrey).

female(anna).
female(maria).
female(ekaterina).
female(olga).
female(natalia).
female(svetlana).

% Отношения брат-сестра
sibling(maria, ivan).
sibling(ivan, maria).
sibling(ekaterina, alexei).
sibling(alexei, ekaterina).
sibling(olga, dmitri).
sibling(dmitri, olga).

% Возраст
age(anna, 65).
age(petr, 68).
age(maria, 42).
age(ivan, 45).
age(alex, 40).
age(natalia, 43).
age(ekaterina, 22).
age(alexei, 19).
age(olga, 17).
age(dmitri, 15).
age(svetlana, 3).
age(andrey, 1).

% Отношения отец-ребенок (выводится из parent и male)
father(X, Y) :- parent(X, Y), male(X).

% Отношения мать-ребенок (выводится из parent и female)
mother(X, Y) :- parent(X, Y), female(X).

% Отношения сын-родитель
son(X, Y) :- parent(Y, X), male(X).

% Отношения дочь-родитель
daughter(X, Y) :- parent(Y, X), female(X).

% Отношения дедушка-внук
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% Отношения дядя-племянник
uncle(X, Z) :- parent(Y, Z), sibling(X, Y), male(X).
aunt(X, Z) :- parent(Y, Z), sibling(X, Y), female(X).