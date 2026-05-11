% 祖孙关系判断规则 (Grandparent Relationship Rule)

% 定义父子/母子关系事实 (Parent facts)
% parent(Parent, Child).
parent(john, mary).
parent(john, tom).
parent(mary, ann).
parent(tom, bob).
parent(lisa, ann).
parent(lisa, bob).

% 祖孙关系规则: X 是 Y 的祖父母，当且仅当 X 是 Z 的父母，且 Z 是 Y 的父母
% grandparent(X, Y) :- parent(X, Z), parent(Z, Y).
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

/* 示例查询:
   ?- grandparent(john, ann).  % 应返回 true (john -> mary -> ann)
   ?- grandparent(john, bob).  % 应返回 true (john -> tom -> bob)
   ?- grandparent(mary, bob).  % 应返回 false
   ?- grandparent(X, ann).     % 查找 ann 的祖父母
*/
