-module(maislurp-client-erlang_tracking_client_report_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_client_report_dto/0]).

-type maislurp-client-erlang_tracking_client_report_dto() ::
    #{ 'campaign' := binary(),
       'since' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'before' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'sampledMessages' := integer(),
       'truncated' := boolean(),
       'images' := maislurp-client-erlang_tracking_signal_counts_dto:maislurp-client-erlang_tracking_signal_counts_dto(),
       'clicks' := maislurp-client-erlang_tracking_signal_counts_dto:maislurp-client-erlang_tracking_signal_counts_dto()
     }.

encode(#{ 'campaign' := Campaign,
          'since' := Since,
          'before' := Before,
          'sampledMessages' := SampledMessages,
          'truncated' := Truncated,
          'images' := Images,
          'clicks' := Clicks
        }) ->
    #{ 'campaign' => Campaign,
       'since' => Since,
       'before' => Before,
       'sampledMessages' => SampledMessages,
       'truncated' => Truncated,
       'images' => Images,
       'clicks' => Clicks
     }.
