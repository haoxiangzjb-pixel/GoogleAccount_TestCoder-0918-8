% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(liz, emma).
parent(john, mary).
parent(mary, ann).
parent(ann, kate).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别事实
male(tom).
male(bob).
male(john).
female(liz).
female(mary).
female(ann).
female(kate).
female(emma).