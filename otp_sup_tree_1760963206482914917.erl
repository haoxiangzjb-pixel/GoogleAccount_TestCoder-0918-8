%% OTP Application Supervision Tree
%% 
%% This file describes the complete supervision tree for the OTP application.
%% The structure follows OTP design principles with a top-level supervisor
%% that manages child processes and other supervisors.

%% Application Structure:
%% 
%% my_app (application)
%% └── my_app_sup (supervisor)
%%     ├── my_worker (worker)
%%     ├── my_server (gen_server worker)
%%     └── subtree_sup (supervisor)
%%         └── subtree_server (gen_server worker)
%%

%% Key Features of this Supervision Tree:
%%
%% 1. Top-level supervisor (my_app_sup) uses 'one_for_one' restart strategy
%% 2. Contains both worker and supervisor child processes
%% 3. Includes a subtree with its own supervisor hierarchy
%% 4. Uses modern map-based child specifications
%% 5. Proper OTP behaviors implemented for all components

%% The supervision tree ensures fault tolerance by:
%% - Automatically restarting failed processes
%% - Limiting restart intensity to prevent system overload
%% - Isolating failures to specific parts of the tree