%% @doc Complete OTP Application Supervision Tree
%% This file contains the application specification for an OTP supervision tree.
%% It includes the application callback module that starts the supervision tree.
-module(otp_app_tree_675153).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    %% Start the supervisor which contains the worker processes
    otp_sup_tree_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Internal functions
%%====================================================================

%% To complete the supervision tree, you would also need to create:
%%
%% 1. A supervisor module (e.g., otp_sup_tree_sup.erl):
%% 
%% -module(otp_sup_tree_sup).
%% -behaviour(supervisor).
%% 
%% -export([start_link/0]).
%% -export([init/1]).
%% 
%% start_link() ->
%%     supervisor:start_link({local, ?MODULE}, ?MODULE, []).
%% 
%% init([]) ->
%%     SupFlags = #{strategy => one_for_one, intensity => 5, period => 60},
%%     
%%     ChildSpecs = [
%%         #{
%%             id => worker_1,
%%             start => {otp_sup_tree_worker, start_link, []},
%%             restart => permanent,
%%             shutdown => 5000,
%%             type => worker,
%%             modules => [otp_sup_tree_worker]
%%         }
%%     ],
%%     
%%     {ok, {SupFlags, ChildSpecs}}.
%%
%% 2. A worker module (e.g., otp_sup_tree_worker.erl):
%% 
%% -module(otp_sup_tree_worker).
%% -behaviour(gen_server).
%% 
%% -export([start_link/0]).
%% -export([init/1, handle_call/3, handle_cast/2, handle_info/2,
%%          terminate/2, code_change/3]).
%% 
%% start_link() ->
%%     gen_server:start_link(?MODULE, [], []).
%% 
%% init([]) ->
%%     {ok, #{}}.
%% 
%% handle_call(_Request, _From, State) ->
%%     {reply, ok, State}.
%% 
%% handle_cast(_Msg, State) ->
%%     {noreply, State}.
%% 
%% handle_info(_Info, State) ->
%%     {noreply, State}.
%% 
%% terminate(_Reason, _State) ->
%%     ok.
%% 
%% code_change(_OldVsn, State, _Extra) ->
%%     {ok, State}.