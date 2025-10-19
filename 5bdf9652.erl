%% OTP Application with Supervision Tree
%% This file contains a complete OTP application with supervisor and worker

-module(otp_supervision_tree).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([start_link/0, init/1]).

%% Gen Server Worker
-behaviour(gen_server).
-export([start_link_worker/1]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%%% Application Callbacks %%%

start(_StartType, _StartArgs) ->
    otp_supervision_tree:start_link().

stop(_State) ->
    ok.

%%% Supervisor Callbacks %%%

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = {worker, {otp_supervision_tree, start_link_worker, []},
              permanent, 5000, worker, [otp_supervision_tree]},
    {ok, { {one_for_one, 5, 10}, [Worker]} }.

%%% Gen Server Worker Callbacks %%%

start_link_worker(Args) ->
    gen_server:start_link(?MODULE, Args, []).

init(State) ->
    {ok, State}.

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