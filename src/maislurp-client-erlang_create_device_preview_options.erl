-module(maislurp-client-erlang_create_device_preview_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_create_device_preview_options/0]).

-type maislurp-client-erlang_create_device_preview_options() ::
    #{ 'targets' => list(),
       'allTargets' => boolean(),
       'qa' => maislurp-client-erlang_create_device_preview_qa_options:maislurp-client-erlang_create_device_preview_qa_options(),
       'folderId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'capture' => maislurp-client-erlang_device_preview_capture_options:maislurp-client-erlang_device_preview_capture_options()
     }.

encode(#{ 'targets' := Targets,
          'allTargets' := AllTargets,
          'qa' := Qa,
          'folderId' := FolderId,
          'capture' := Capture
        }) ->
    #{ 'targets' => Targets,
       'allTargets' => AllTargets,
       'qa' => Qa,
       'folderId' => FolderId,
       'capture' => Capture
     }.
