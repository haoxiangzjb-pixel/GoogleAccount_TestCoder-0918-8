% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系：更通用的关系
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 查询示例:
% ?- grandparent(tom, ann).  % 检查tom是否是ann的祖父母
% ?- grandparent(X, jim).    % 找出jim的所有祖父母
% ?- ancestor(tom, jim).     % 检查tom是否是jim的祖先(包括祖父母、曾祖父母等)