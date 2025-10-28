-module(simple_app_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {simple_worker,
         {simple_worker, start_link, []},
         permanent,
         5000,
         worker,
         [simple_worker]}
    ],
    
    %% Return supervisor flags and child specifications
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    {ok, {SupFlags, ChildSpecs}}.