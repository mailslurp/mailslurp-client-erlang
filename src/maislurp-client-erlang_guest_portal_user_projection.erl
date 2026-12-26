-module(maislurp-client-erlang_guest_portal_user_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_guest_portal_user_projection/0]).

-type maislurp-client-erlang_guest_portal_user_projection() ::
    #{ 'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'username' := binary(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'inboxId' => binary(),
       'emailAddress' => binary(),
       'updatedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'portalId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'createdAt' := CreatedAt,
          'username' := Username,
          'userId' := UserId,
          'inboxId' := InboxId,
          'emailAddress' := EmailAddress,
          'updatedAt' := UpdatedAt,
          'portalId' := PortalId,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'createdAt' => CreatedAt,
       'username' => Username,
       'userId' => UserId,
       'inboxId' => InboxId,
       'emailAddress' => EmailAddress,
       'updatedAt' => UpdatedAt,
       'portalId' => PortalId,
       'name' => Name,
       'id' => Id
     }.
