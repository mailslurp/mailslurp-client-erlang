-module(maislurp-client-erlang_tracking_spend_cap_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_spend_cap_dto/0]).

-type maislurp-client-erlang_tracking_spend_cap_dto() ::
    #{ 'maxTrackedEmails' := integer(),
       'remaining' := integer()
     }.

encode(#{ 'maxTrackedEmails' := MaxTrackedEmails,
          'remaining' := Remaining
        }) ->
    #{ 'maxTrackedEmails' => MaxTrackedEmails,
       'remaining' => Remaining
     }.
