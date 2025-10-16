% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(joe, sam).
parent(sam, ana).
parent(ana, mia).

% 定义祖父关系规则：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：如果X是Y的母亲，且Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别事实（用于区分祖父和祖母）
male(tom).
male(bob).
male(joe).
male(sam).

female(sue).
female(liz).
female(ana).
female(mia).