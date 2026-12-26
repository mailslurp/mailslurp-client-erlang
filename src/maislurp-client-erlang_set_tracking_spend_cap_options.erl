-module(maislurp-client-erlang_set_tracking_spend_cap_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_set_tracking_spend_cap_options/0]).

-type maislurp-client-erlang_set_tracking_spend_cap_options() ::
    #{ 'maxTrackedEmails' => integer()
     }.

encode(#{ 'maxTrackedEmails' := MaxTrackedEmails
        }) ->
    #{ 'maxTrackedEmails' => MaxTrackedEmails
     }.
