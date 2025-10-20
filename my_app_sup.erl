-module(my_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker
        #{id => my_worker,
          start => {my_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]},
        
        % Example gen_server
        #{id => my_server,
          start => {my_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_server]},
        
        % Example supervisor (for a subtree)
        #{id => subtree_sup,
          start => {subtree_sup, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => supervisor,
          modules => [subtree_sup]}
    ],
    
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 100},
    
    {ok, {SupFlags, ChildSpecs}}.