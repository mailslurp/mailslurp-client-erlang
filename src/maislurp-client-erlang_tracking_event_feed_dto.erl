-module(maislurp-client-erlang_tracking_event_feed_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_event_feed_dto/0]).

-type maislurp-client-erlang_tracking_event_feed_dto() ::
    #{ 'events' := list(),
       'nextCursor' := binary()
     }.

encode(#{ 'events' := Events,
          'nextCursor' := NextCursor
        }) ->
    #{ 'events' => Events,
       'nextCursor' => NextCursor
     }.
