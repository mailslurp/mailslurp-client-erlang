-module(maislurp-client-erlang_ai_transform_mapping_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_ai_transform_mapping_projection/0]).

-type maislurp-client-erlang_ai_transform_mapping_projection() ::
    #{ 'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'entityId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'entityType' := binary(),
       'aiTransformId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'contentSelector' => binary(),
       'triggerSelector' => binary(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'createdAt' := CreatedAt,
          'userId' := UserId,
          'entityId' := EntityId,
          'entityType' := EntityType,
          'aiTransformId' := AiTransformId,
          'contentSelector' := ContentSelector,
          'triggerSelector' := TriggerSelector,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'createdAt' => CreatedAt,
       'userId' => UserId,
       'entityId' => EntityId,
       'entityType' => EntityType,
       'aiTransformId' => AiTransformId,
       'contentSelector' => ContentSelector,
       'triggerSelector' => TriggerSelector,
       'name' => Name,
       'id' => Id
     }.
