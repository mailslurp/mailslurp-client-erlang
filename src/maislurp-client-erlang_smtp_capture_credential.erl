-module(maislurp-client-erlang_smtp_capture_credential).

-export([encode/1]).

-export_type([maislurp-client-erlang_smtp_capture_credential/0]).

-type maislurp-client-erlang_smtp_capture_credential() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'inboxId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'label' := binary(),
       'username' := binary(),
       'host' := binary(),
       'port' := integer(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time()
     }.

encode(#{ 'id' := Id,
          'inboxId' := InboxId,
          'label' := Label,
          'username' := Username,
          'host' := Host,
          'port' := Port,
          'createdAt' := CreatedAt
        }) ->
    #{ 'id' => Id,
       'inboxId' => InboxId,
       'label' => Label,
       'username' => Username,
       'host' => Host,
       'port' => Port,
       'createdAt' => CreatedAt
     }.
