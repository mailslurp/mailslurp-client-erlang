-module(maislurp-client-erlang_device_preview_profile_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_profile_dto/0]).

-type maislurp-client-erlang_device_preview_profile_dto() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'localPart' := binary(),
       'displayName' => binary(),
       'targets' => list(),
       'allTargets' => boolean(),
       'enabled' := boolean(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'updatedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'capture' => maislurp-client-erlang_device_preview_capture_options:maislurp-client-erlang_device_preview_capture_options()
     }.

encode(#{ 'id' := Id,
          'userId' := UserId,
          'localPart' := LocalPart,
          'displayName' := DisplayName,
          'targets' := Targets,
          'allTargets' := AllTargets,
          'enabled' := Enabled,
          'createdAt' := CreatedAt,
          'updatedAt' := UpdatedAt,
          'capture' := Capture
        }) ->
    #{ 'id' => Id,
       'userId' => UserId,
       'localPart' => LocalPart,
       'displayName' => DisplayName,
       'targets' => Targets,
       'allTargets' => AllTargets,
       'enabled' => Enabled,
       'createdAt' => CreatedAt,
       'updatedAt' => UpdatedAt,
       'capture' => Capture
     }.
