% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, pat).
parent(pat, jim).
parent(jim, ann).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（可选，这里与祖父使用同一规则，因为parent关系已包含母亲）
% 如果需要区分，可以添加grandmother/2和grandfather/2规则

% 查询示例:
% ?- grandparent(tom, liz).  % true (tom是liz的祖父)
% ?- grandparent(pam, liz).  % true (pam是liz的祖母)
% ?- grandparent(tom, ann).  % true (tom是ann的曾祖父，但也是祖辈关系)
% ?- grandparent(X, liz).    % 查询谁是liz的祖父母
% ?- grandparent(pam, X).    % 查询pam的孙子/孙女有哪些