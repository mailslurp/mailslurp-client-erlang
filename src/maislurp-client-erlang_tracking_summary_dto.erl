-module(maislurp-client-erlang_tracking_summary_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_summary_dto/0]).

-type maislurp-client-erlang_tracking_summary_dto() ::
    #{ 'groupBy' := binary(),
       'rows' := list()
     }.

encode(#{ 'groupBy' := GroupBy,
          'rows' := Rows
        }) ->
    #{ 'groupBy' => GroupBy,
       'rows' => Rows
     }.
