-module(maislurp-client-erlang_webhook_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_webhook_projection/0]).

-type maislurp-client-erlang_webhook_projection() ::
    #{ 'eventName' => binary(),
       'password' => binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'url' := binary(),
       'username' => binary(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'inboxId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'enabled' => boolean(),
       'updatedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'aiTransformerId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'phoneNumberId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'aiTransformId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'healthStatus' => binary(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'eventName' := EventName,
          'password' := Password,
          'createdAt' := CreatedAt,
          'url' := Url,
          'username' := Username,
          'userId' := UserId,
          'inboxId' := InboxId,
          'enabled' := Enabled,
          'updatedAt' := UpdatedAt,
          'aiTransformerId' := AiTransformerId,
          'phoneNumberId' := PhoneNumberId,
          'aiTransformId' := AiTransformId,
          'healthStatus' := HealthStatus,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'eventName' => EventName,
       'password' => Password,
       'createdAt' => CreatedAt,
       'url' => Url,
       'username' => Username,
       'userId' => UserId,
       'inboxId' => InboxId,
       'enabled' => Enabled,
       'updatedAt' => UpdatedAt,
       'aiTransformerId' => AiTransformerId,
       'phoneNumberId' => PhoneNumberId,
       'aiTransformId' => AiTransformId,
       'healthStatus' => HealthStatus,
       'name' => Name,
       'id' => Id
     }.
