-module(maislurp-client-erlang_create_tracked_emails_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_create_tracked_emails_options/0]).

-type maislurp-client-erlang_create_tracked_emails_options() ::
    #{ 'html' => binary(),
       'text' => binary(),
       'subject' => binary(),
       'recipients' := list(),
       'campaign' => binary(),
       'tags' => list(),
       'metadata' => maps:map(),
       'trackOpens' => boolean(),
       'trackClicks' => boolean(),
       'excludeUrlPatterns' => list(),
       'output' => binary(),
       'inboxId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'messageId' => binary()
     }.

encode(#{ 'html' := Html,
          'text' := Text,
          'subject' := Subject,
          'recipients' := Recipients,
          'campaign' := Campaign,
          'tags' := Tags,
          'metadata' := Metadata,
          'trackOpens' := TrackOpens,
          'trackClicks' := TrackClicks,
          'excludeUrlPatterns' := ExcludeUrlPatterns,
          'output' := Output,
          'inboxId' := InboxId,
          'messageId' := MessageId
        }) ->
    #{ 'html' => Html,
       'text' => Text,
       'subject' => Subject,
       'recipients' => Recipients,
       'campaign' => Campaign,
       'tags' => Tags,
       'metadata' => Metadata,
       'trackOpens' => TrackOpens,
       'trackClicks' => TrackClicks,
       'excludeUrlPatterns' => ExcludeUrlPatterns,
       'output' => Output,
       'inboxId' => InboxId,
       'messageId' => MessageId
     }.
