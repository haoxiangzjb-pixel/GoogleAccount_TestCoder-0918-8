%% OTP Application Supervision Tree
%% This file contains the complete structure of a basic OTP application with supervision tree

%% Application Module
-module(simple_app).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    simple_sup:start_link().

stop(_State) ->
    ok.


%% Supervisor Module
-module(simple_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [#{id => worker1,
                    start => {simple_worker, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [simple_worker]},
                  #{id => worker2,
                    start => {simple_worker, start_link, [worker2]},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [simple_worker]}],
    
    {ok, {SupFlags, ChildSpecs}}.


%% Worker Module
-module(simple_worker).
-behaviour(gen_server).

%% API
-export([start_link/1, start_link/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {name = undefined}).

start_link() ->
    start_link(worker1).

start_link(Name) ->
    gen_server:start_link(?MODULE, [Name], []).

init([Name]) ->
    State = #state{name = Name},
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