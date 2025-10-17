% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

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

% 定义祖孙关系（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系辅助判断
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.