-module(simple_worker).
-behaviour(gen_server).

%% API
-export([start_link/1, start_link/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {name = undefined}).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    start_link(worker1).

start_link(Name) ->
    gen_server:start_link(?MODULE, [Name], []).

%%====================================================================
%% Gen Server callbacks
%%====================================================================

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