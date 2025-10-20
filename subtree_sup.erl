-module(subtree_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link(?MODULE, []).

init([]) ->
    % Define child specifications for the subtree
    ChildSpecs = [
        % Example gen_server in the subtree
        #{id => subtree_server,
          start => {subtree_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [subtree_server]}
    ],
    
    % Supervisor strategy for the subtree
    SupFlags = #{strategy => one_for_one,
                 intensity => 5,
                 period => 100},
    
    {ok, {SupFlags, ChildSpecs}}.