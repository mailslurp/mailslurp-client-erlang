-module(maislurp-client-erlang_tracking_signal_counts_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_signal_counts_dto/0]).

-type maislurp-client-erlang_tracking_signal_counts_dto() ::
    #{ 'enabledMessages' := integer(),
       'noSignalMessages' := integer(),
       'bySignal' := maps:map()
     }.

encode(#{ 'enabledMessages' := EnabledMessages,
          'noSignalMessages' := NoSignalMessages,
          'bySignal' := BySignal
        }) ->
    #{ 'enabledMessages' => EnabledMessages,
       'noSignalMessages' => NoSignalMessages,
       'bySignal' => BySignal
     }.
