-module(maislurp-client-erlang_tracking_summary_row_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_summary_row_dto/0]).

-type maislurp-client-erlang_tracking_summary_row_dto() ::
    #{ 'key' => binary(),
       'tracked' := integer(),
       'anyOpened' := integer(),
       'humanOpened' := integer(),
       'clicked' := integer(),
       'replied' := integer(),
       'humanOpenRate' := float(),
       'clickRate' := float(),
       'replyRate' := float()
     }.

encode(#{ 'key' := Key,
          'tracked' := Tracked,
          'anyOpened' := AnyOpened,
          'humanOpened' := HumanOpened,
          'clicked' := Clicked,
          'replied' := Replied,
          'humanOpenRate' := HumanOpenRate,
          'clickRate' := ClickRate,
          'replyRate' := ReplyRate
        }) ->
    #{ 'key' => Key,
       'tracked' => Tracked,
       'anyOpened' => AnyOpened,
       'humanOpened' => HumanOpened,
       'clicked' => Clicked,
       'replied' => Replied,
       'humanOpenRate' => HumanOpenRate,
       'clickRate' => ClickRate,
       'replyRate' => ReplyRate
     }.
