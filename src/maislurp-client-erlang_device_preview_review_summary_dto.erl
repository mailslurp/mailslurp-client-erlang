-module(maislurp-client-erlang_device_preview_review_summary_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_review_summary_dto/0]).

-type maislurp-client-erlang_device_preview_review_summary_dto() ::
    #{ 'runId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'status' := binary(),
       'latest' => maislurp-client-erlang_device_preview_review_decision_dto:maislurp-client-erlang_device_preview_review_decision_dto(),
       'history' := list(),
       'resolvedIds' := list(),
       'dismissedIds' := list(),
       'slackUpdated' => boolean()
     }.

encode(#{ 'runId' := RunId,
          'status' := Status,
          'latest' := Latest,
          'history' := History,
          'resolvedIds' := ResolvedIds,
          'dismissedIds' := DismissedIds,
          'slackUpdated' := SlackUpdated
        }) ->
    #{ 'runId' => RunId,
       'status' => Status,
       'latest' => Latest,
       'history' => History,
       'resolvedIds' => ResolvedIds,
       'dismissedIds' => DismissedIds,
       'slackUpdated' => SlackUpdated
     }.
