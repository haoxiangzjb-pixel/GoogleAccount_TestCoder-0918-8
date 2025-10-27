% База фактов о семье на языке Prolog

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(cathy).
female(diana).
female(elena).

% Родительские отношения
parent(alex, bob).      % alex - родитель bob
parent(alex, cathy).    % alex - родитель cathy
parent(beth, bob).      % beth - родитель bob
parent(beth, cathy).    % beth - родитель cathy
parent(charlie, david). % charlie - родитель david
parent(cathy, david).   % cathy - родитель david
parent(david, edward).  % david - родитель edward
parent(diana, edward).  % diana - родитель edward

% Правила
father(F, C) :- male(F), parent(F, C).           % F - отец C
mother(M, C) :- female(M), parent(M, C).         % M - мать C
grandparent(G, C) :- parent(G, X), parent(X, C). % G - бабушка/дедушка C
grandfather(G, C) :- male(G), grandparent(G, C). % G - дедушка C
grandmother(G, C) :- female(G), grandparent(G, C). % G - бабушка C
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y. % X и Y - братья/сестры
brother(X, Y) :- male(X), sibling(X, Y).         % X - брат Y
sister(X, Y) :- female(X), sibling(X, Y).        % X - сестра Y