-module(maislurp-client-erlang_missed_sms_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_missed_sms_projection/0]).

-type maislurp-client-erlang_missed_sms_projection() ::
    #{ 'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'phoneNumber' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'fromNumber' := binary(),
       'sid' := binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'createdAt' := CreatedAt,
          'userId' := UserId,
          'phoneNumber' := PhoneNumber,
          'fromNumber' := FromNumber,
          'sid' := Sid,
          'id' := Id
        }) ->
    #{ 'createdAt' => CreatedAt,
       'userId' => UserId,
       'phoneNumber' => PhoneNumber,
       'fromNumber' => FromNumber,
       'sid' => Sid,
       'id' => Id
     }.
