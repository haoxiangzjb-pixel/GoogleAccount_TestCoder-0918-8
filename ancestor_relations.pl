% 定义父子关系的事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, pat).
parent(pat, jim).
parent(jim, ann).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系的通用规则（可以是祖父母、曾祖父母等）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).