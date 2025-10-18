% 定义父母关系（示例事实）
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父/祖母关系
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :- grandparent(X, Z).

% 定义祖孙关系（通用）
grandson(X, Y) :- grandparent(Y, X), male(X).
granddaughter(X, Y) :- grandparent(Y, X), female(X).

% 性别定义（示例事实）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).