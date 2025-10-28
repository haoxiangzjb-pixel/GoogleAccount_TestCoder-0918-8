-module(supervisor_tree).
-behaviour(application).
-behaviour(supervisor).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor.
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% Application callbacks
%% ===================================================================

start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================

init([]) ->
    % Define child processes
    ChildSpecs = [
        ?CHILD(worker_one, worker),
        ?CHILD(worker_two, worker),
        ?CHILD(gen_server_one, worker),
        ?CHILD(sup_one, supervisor)
    ],
    
    % Define supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    % Return supervisor specification
    {ok, {SupFlags, ChildSpecs}}.