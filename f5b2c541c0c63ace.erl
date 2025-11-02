%% Supervision Tree for my_app OTP Application
%% This module defines the complete supervision structure

-module(f5b2c541c0c63ace).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callback
-export([init/1]).

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {
            my_worker,
            {my_worker, start_link, []},
            permanent,
            5000,
            worker,
            [my_worker]
        }
    ],
    %% Return supervisor specification
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.