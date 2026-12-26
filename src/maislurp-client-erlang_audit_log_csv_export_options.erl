-module(maislurp-client-erlang_audit_log_csv_export_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_audit_log_csv_export_options/0]).

-type maislurp-client-erlang_audit_log_csv_export_options() ::
    #{ 'filters' := maislurp-client-erlang_audit_log_search_options:maislurp-client-erlang_audit_log_search_options(),
       'actions' := list()
     }.

encode(#{ 'filters' := Filters,
          'actions' := Actions
        }) ->
    #{ 'filters' => Filters,
       'actions' => Actions
     }.
