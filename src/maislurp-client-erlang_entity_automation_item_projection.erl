-module(maislurp-client-erlang_entity_automation_item_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_entity_automation_item_projection/0]).

-type maislurp-client-erlang_entity_automation_item_projection() ::
    #{ 'automationType' := binary(),
       'inboxId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'action' => binary(),
       'phoneId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'automationType' := AutomationType,
          'inboxId' := InboxId,
          'action' := Action,
          'phoneId' := PhoneId,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'automationType' => AutomationType,
       'inboxId' => InboxId,
       'action' => Action,
       'phoneId' => PhoneId,
       'name' => Name,
       'id' => Id
     }.
