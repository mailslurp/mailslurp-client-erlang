-module(maislurp-client-erlang_device_preview_target_incident_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_target_incident_dto/0]).

-type maislurp-client-erlang_device_preview_target_incident_dto() ::
    #{ 'type' := binary(),
       'message' := binary(),
       'blocksNewRenders' := boolean(),
       'updatedAt' => binary(),
       'reviewAt' => binary(),
       'reviewRequired' := boolean()
     }.

encode(#{ 'type' := Type,
          'message' := Message,
          'blocksNewRenders' := BlocksNewRenders,
          'updatedAt' := UpdatedAt,
          'reviewAt' := ReviewAt,
          'reviewRequired' := ReviewRequired
        }) ->
    #{ 'type' => Type,
       'message' => Message,
       'blocksNewRenders' => BlocksNewRenders,
       'updatedAt' => UpdatedAt,
       'reviewAt' => ReviewAt,
       'reviewRequired' => ReviewRequired
     }.
