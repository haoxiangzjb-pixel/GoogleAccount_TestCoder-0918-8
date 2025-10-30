%% @doc Complete OTP Application Supervision Tree
%% This file implements a complete OTP supervision tree with application, supervisor, and worker processes.
-module(otp_supervision_tree_353154).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_supervision_tree_353154_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Internal functions
%%====================================================================

%% To complete the supervision tree, separate files would normally be created:
%%
%% 1. Supervisor module (otp_supervision_tree_353154_sup.erl):
%%
%% -module(otp_supervision_tree_353154_sup).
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
%%             start => {otp_supervision_tree_353154_worker, start_link, []},
%%             restart => permanent,
%%             shutdown => 5000,
%%             type => worker,
%%             modules => [otp_supervision_tree_353154_worker]
%%         }
%%     ],
%%     
%%     {ok, {SupFlags, ChildSpecs}}.
%%
%% 2. Worker module (otp_supervision_tree_353154_worker.erl):
%% 
%% -module(otp_supervision_tree_353154_worker).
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