% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, alice).
parent(mary, bob).
parent(tom, lisa).
parent(tom, jack).
parent(alice, sarah).
parent(bob, mike).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖孙关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(john).
male(tom).
male(bob).
male(jack).
male(mike).

female(mary).
female(alice).
female(lisa).
female(sarah).