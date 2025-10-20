%% OTP Application with Supervisor Tree
%% This module demonstrates a complete OTP application structure with a supervisor tree.

-module(app_sup_tree_8927).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([start_link/0, init/1]).

%% Gen Server Worker
-behaviour(gen_server).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Application API
start(_StartType, _StartArgs) ->
    app_sup_tree_8927:start_link().

stop(_State) ->
    ok.

%% Supervisor API
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        {worker_1,
         {app_sup_tree_8927, start_link, []},
         permanent,
         5000,
         worker,
         [app_sup_tree_8927]}
    ],
    % Return supervisor flags and child specifications
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.

%% Gen Server implementation (simplified for this combined module)
init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.