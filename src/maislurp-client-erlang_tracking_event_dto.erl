-module(maislurp-client-erlang_tracking_event_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_event_dto/0]).

-type maislurp-client-erlang_tracking_event_dto() ::
    #{ 'eventId' := binary(),
       'trackedEmailId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'type' := binary(),
       'linkIndex' => integer(),
       'linkUrl' => binary(),
       'occurredAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'classification' := binary(),
       'client' := binary(),
       'humanLikely' := boolean()
     }.

encode(#{ 'eventId' := EventId,
          'trackedEmailId' := TrackedEmailId,
          'type' := Type,
          'linkIndex' := LinkIndex,
          'linkUrl' := LinkUrl,
          'occurredAt' := OccurredAt,
          'classification' := Classification,
          'client' := Client,
          'humanLikely' := HumanLikely
        }) ->
    #{ 'eventId' => EventId,
       'trackedEmailId' => TrackedEmailId,
       'type' => Type,
       'linkIndex' => LinkIndex,
       'linkUrl' => LinkUrl,
       'occurredAt' => OccurredAt,
       'classification' => Classification,
       'client' => Client,
       'humanLikely' => HumanLikely
     }.
