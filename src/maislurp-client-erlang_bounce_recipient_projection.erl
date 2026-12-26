-module(maislurp-client-erlang_bounce_recipient_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_bounce_recipient_projection/0]).

-type maislurp-client-erlang_bounce_recipient_projection() ::
    #{ 'status' => binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'recipient' := binary(),
       'action' => binary(),
       'bounceType' => binary(),
       'sentEmailId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'id' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'status' := Status,
          'createdAt' := CreatedAt,
          'recipient' := Recipient,
          'action' := Action,
          'bounceType' := BounceType,
          'sentEmailId' := SentEmailId,
          'id' := Id
        }) ->
    #{ 'status' => Status,
       'createdAt' => CreatedAt,
       'recipient' => Recipient,
       'action' => Action,
       'bounceType' => BounceType,
       'sentEmailId' => SentEmailId,
       'id' => Id
     }.
