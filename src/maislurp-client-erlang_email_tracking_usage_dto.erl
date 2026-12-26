-module(maislurp-client-erlang_email_tracking_usage_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_email_tracking_usage_dto/0]).

-type maislurp-client-erlang_email_tracking_usage_dto() ::
    #{ 'periodStart' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'periodEnd' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'included' := integer(),
       'used' := integer(),
       'remainingIncluded' := integer(),
       'overageEnabled' := boolean(),
       'overageThisPeriod' := integer(),
       'warning' => binary(),
       'spendCap' => maislurp-client-erlang_tracking_spend_cap_dto:maislurp-client-erlang_tracking_spend_cap_dto()
     }.

encode(#{ 'periodStart' := PeriodStart,
          'periodEnd' := PeriodEnd,
          'included' := Included,
          'used' := Used,
          'remainingIncluded' := RemainingIncluded,
          'overageEnabled' := OverageEnabled,
          'overageThisPeriod' := OverageThisPeriod,
          'warning' := Warning,
          'spendCap' := SpendCap
        }) ->
    #{ 'periodStart' => PeriodStart,
       'periodEnd' => PeriodEnd,
       'included' => Included,
       'used' => Used,
       'remainingIncluded' => RemainingIncluded,
       'overageEnabled' => OverageEnabled,
       'overageThisPeriod' => OverageThisPeriod,
       'warning' => Warning,
       'spendCap' => SpendCap
     }.
