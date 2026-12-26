-module(maislurp-client-erlang_sandbox_capture_usage).

-export([encode/1]).

-export_type([maislurp-client-erlang_sandbox_capture_usage/0]).

-type maislurp-client-erlang_sandbox_capture_usage() ::
    #{ 'enabled' := boolean(),
       'limit' := integer(),
       'used' := integer(),
       'remaining' := integer(),
       'resetsAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'recipientLimit' := integer()
     }.

encode(#{ 'enabled' := Enabled,
          'limit' := Limit,
          'used' := Used,
          'remaining' := Remaining,
          'resetsAt' := ResetsAt,
          'recipientLimit' := RecipientLimit
        }) ->
    #{ 'enabled' => Enabled,
       'limit' => Limit,
       'used' => Used,
       'remaining' => Remaining,
       'resetsAt' => ResetsAt,
       'recipientLimit' => RecipientLimit
     }.
