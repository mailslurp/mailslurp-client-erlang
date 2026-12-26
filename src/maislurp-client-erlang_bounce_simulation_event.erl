-module(maislurp-client-erlang_bounce_simulation_event).

-export([encode/1]).

-export_type([maislurp-client-erlang_bounce_simulation_event/0]).

-type maislurp-client-erlang_bounce_simulation_event() ::
    #{ 'observedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'phase' := binary(),
       'code' := integer(),
       'enhancedCode' := binary(),
       'reason' := binary()
     }.

encode(#{ 'observedAt' := ObservedAt,
          'phase' := Phase,
          'code' := Code,
          'enhancedCode' := EnhancedCode,
          'reason' := Reason
        }) ->
    #{ 'observedAt' => ObservedAt,
       'phase' => Phase,
       'code' => Code,
       'enhancedCode' => EnhancedCode,
       'reason' => Reason
     }.
