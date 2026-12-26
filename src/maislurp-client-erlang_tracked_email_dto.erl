-module(maislurp-client-erlang_tracked_email_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracked_email_dto/0]).

-type maislurp-client-erlang_tracked_email_dto() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'batchId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'recipient' := binary(),
       'externalId' => binary(),
       'campaign' => binary(),
       'tags' := list(),
       'metadata' := maps:map(),
       'inboxId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'trackOpens' := boolean(),
       'trackClicks' := boolean(),
       'state' := binary(),
       'openCount' := integer(),
       'humanOpenCount' := integer(),
       'clickCount' := integer(),
       'firstOpenAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'firstHumanOpenAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'lastOpenAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'firstClickAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'repliedAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'stoppedAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time()
     }.

encode(#{ 'id' := Id,
          'batchId' := BatchId,
          'recipient' := Recipient,
          'externalId' := ExternalId,
          'campaign' := Campaign,
          'tags' := Tags,
          'metadata' := Metadata,
          'inboxId' := InboxId,
          'trackOpens' := TrackOpens,
          'trackClicks' := TrackClicks,
          'state' := State,
          'openCount' := OpenCount,
          'humanOpenCount' := HumanOpenCount,
          'clickCount' := ClickCount,
          'firstOpenAt' := FirstOpenAt,
          'firstHumanOpenAt' := FirstHumanOpenAt,
          'lastOpenAt' := LastOpenAt,
          'firstClickAt' := FirstClickAt,
          'repliedAt' := RepliedAt,
          'stoppedAt' := StoppedAt,
          'createdAt' := CreatedAt
        }) ->
    #{ 'id' => Id,
       'batchId' => BatchId,
       'recipient' => Recipient,
       'externalId' => ExternalId,
       'campaign' => Campaign,
       'tags' => Tags,
       'metadata' => Metadata,
       'inboxId' => InboxId,
       'trackOpens' => TrackOpens,
       'trackClicks' => TrackClicks,
       'state' => State,
       'openCount' => OpenCount,
       'humanOpenCount' => HumanOpenCount,
       'clickCount' => ClickCount,
       'firstOpenAt' => FirstOpenAt,
       'firstHumanOpenAt' => FirstHumanOpenAt,
       'lastOpenAt' => LastOpenAt,
       'firstClickAt' => FirstClickAt,
       'repliedAt' => RepliedAt,
       'stoppedAt' => StoppedAt,
       'createdAt' => CreatedAt
     }.
