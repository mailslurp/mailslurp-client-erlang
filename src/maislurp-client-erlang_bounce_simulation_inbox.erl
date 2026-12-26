-module(maislurp-client-erlang_bounce_simulation_inbox).

-export([encode/1]).

-export_type([maislurp-client-erlang_bounce_simulation_inbox/0]).

-type maislurp-client-erlang_bounce_simulation_inbox() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'emailAddress' := binary(),
       'name' => binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time()
     }.

encode(#{ 'id' := Id,
          'emailAddress' := EmailAddress,
          'name' := Name,
          'createdAt' := CreatedAt
        }) ->
    #{ 'id' => Id,
       'emailAddress' => EmailAddress,
       'name' => Name,
       'createdAt' => CreatedAt
     }.
