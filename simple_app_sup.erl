-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        {simple_worker,
         {simple_worker, start_link, []},
         permanent,
         5000,
         worker,
         [simple_worker]}
    ],
    % Return supervisor flags and child specifications
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.