-module(maislurp-client-erlang_create_device_preview_review_decision_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_create_device_preview_review_decision_options/0]).

-type maislurp-client-erlang_create_device_preview_review_decision_options() ::
    #{ 'decision' := binary(),
       'comment' => binary(),
       'targetId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'decision' := Decision,
          'comment' := Comment,
          'targetId' := TargetId
        }) ->
    #{ 'decision' => Decision,
       'comment' => Comment,
       'targetId' => TargetId
     }.
