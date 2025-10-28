%% OTP Application with Supervisor Tree
%% Complete OTP application in a single file

-module(otp_app_tree_67890).
-behaviour(application).
-behaviour(supervisor).
-behaviour(gen_server).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-export([init/1, start_link/0]).

%% Gen_server callbacks for the worker
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% API
-export([start_worker/0, worker_call/1, worker_cast/1]).

-define(SERVER, ?MODULE).
-define(WORKER, simple_worker).
-record(state, {}).

%% Application callbacks implementation
start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor implementation
start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {?WORKER,
         {?MODULE, start_worker, []},
         permanent,
         5000,
         worker,
         [?MODULE]}
    ],
    
    %% Return supervisor flags and child specifications
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    {ok, {SupFlags, ChildSpecs}}.

%% Worker API
start_worker() ->
    gen_server:start_link({local, ?WORKER}, ?MODULE, [], []).

%% Example worker API functions
worker_call(Request) ->
    gen_server:call(?WORKER, Request).

worker_cast(Msg) ->
    gen_server:cast(?WORKER, Msg).

%% Gen_server callbacks implementation
init([]) ->
    {ok, #state{}}.

handle_call(Request, _From, State) ->
    io:format("Received call: ~p~n", [Request]),
    {reply, {ok, Request}, State}.

handle_cast(Msg, State) ->
    io:format("Received cast: ~p~n", [Msg]),
    {noreply, State}.

handle_info(Info, State) ->
    io:format("Received info: ~p~n", [Info]),
    {noreply, State}.

terminate(Reason, _State) ->
    io:format("Terminating with reason: ~p~n", [Reason]),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.