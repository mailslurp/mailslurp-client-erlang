-module(maislurp-client-erlang_create_tracked_emails_result).

-export([encode/1]).

-export_type([maislurp-client-erlang_create_tracked_emails_result/0]).

-type maislurp-client-erlang_create_tracked_emails_result() ::
    #{ 'batchId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'trackingHost' := binary(),
       'links' := list(),
       'untrackedLinks' := list(),
       'htmlTemplate' => binary(),
       'textTemplate' => binary(),
       'emails' := list(),
       'usage' => maislurp-client-erlang_email_tracking_usage_dto:maislurp-client-erlang_email_tracking_usage_dto()
     }.

encode(#{ 'batchId' := BatchId,
          'trackingHost' := TrackingHost,
          'links' := Links,
          'untrackedLinks' := UntrackedLinks,
          'htmlTemplate' := HtmlTemplate,
          'textTemplate' := TextTemplate,
          'emails' := Emails,
          'usage' := Usage
        }) ->
    #{ 'batchId' => BatchId,
       'trackingHost' => TrackingHost,
       'links' => Links,
       'untrackedLinks' => UntrackedLinks,
       'htmlTemplate' => HtmlTemplate,
       'textTemplate' => TextTemplate,
       'emails' => Emails,
       'usage' => Usage
     }.
