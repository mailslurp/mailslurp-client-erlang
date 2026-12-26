-module(maislurp-client-erlang_device_preview_review_decision_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_review_decision_dto/0]).

-type maislurp-client-erlang_device_preview_review_decision_dto() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'runId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'decision' := binary(),
       'actorSource' := binary(),
       'actorDisplayName' => binary(),
       'actorUserId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'comment' => binary(),
       'targetId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'targetLabel' => binary(),
       'feedbackId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time()
     }.

encode(#{ 'id' := Id,
          'runId' := RunId,
          'decision' := Decision,
          'actorSource' := ActorSource,
          'actorDisplayName' := ActorDisplayName,
          'actorUserId' := ActorUserId,
          'comment' := Comment,
          'targetId' := TargetId,
          'targetLabel' := TargetLabel,
          'feedbackId' := FeedbackId,
          'createdAt' := CreatedAt
        }) ->
    #{ 'id' => Id,
       'runId' => RunId,
       'decision' => Decision,
       'actorSource' => ActorSource,
       'actorDisplayName' => ActorDisplayName,
       'actorUserId' => ActorUserId,
       'comment' => Comment,
       'targetId' => TargetId,
       'targetLabel' => TargetLabel,
       'feedbackId' => FeedbackId,
       'createdAt' => CreatedAt
     }.
