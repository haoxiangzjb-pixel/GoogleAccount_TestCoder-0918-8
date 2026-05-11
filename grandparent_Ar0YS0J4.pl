% Prolog rules for grandparent relationship

% parent(X, Y) means X is a parent of Y
parent(john, mary).
parent(mary, ann).
parent(john, tom).
parent(tom, bob).
parent(lisa, tom).
parent(lisa, sue).

% grandparent(X, Y) means X is a grandparent of Y
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% Example queries:
% ?- grandparent(john, ann).  % true (john -> mary -> ann)
% ?- grandparent(john, bob).  % true (john -> tom -> bob)
% ?- grandparent(lisa, bob).  % true (lisa -> tom -> bob)
% ?- grandparent(mary, ann).  % false (mary is parent, not grandparent)
