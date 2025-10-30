% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(joe, sam).
parent(sam, ana).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲或母亲，则X是Z的祖母
% 我们可以使用更通用的grandparent规则，因为它适用于祖父和祖母关系

% 定义祖先关系（更一般化）：直接父母关系
ancestor(X, Z) :-
    parent(X, Z).

% 定义祖先关系（更一般化）：递归定义，如果X是Y的祖先，且Y是Z的父母，则X是Z的祖先
ancestor(X, Z) :-
    ancestor(X, Y),
    parent(Y, Z).

% 特定的祖孙关系规则（祖父或祖母关系）
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 性别定义作为示例
male(tom).
male(joe).
male(bob).
male(sam).

female(sue).
female(liz).
female(ana).