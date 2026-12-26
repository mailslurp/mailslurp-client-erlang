-module(maislurp-client-erlang_tracking_batch_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracking_batch_dto/0]).

-type maislurp-client-erlang_tracking_batch_dto() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'campaign' => binary(),
       'tags' := list(),
       'metadata' := maps:map(),
       'subject' => binary(),
       'output' := binary(),
       'trackOpens' := boolean(),
       'trackClicks' := boolean(),
       'trackingHost' := binary(),
       'recipientCount' := integer(),
       'links' := list(),
       'htmlTemplate' => binary(),
       'textTemplate' => binary(),
       'engagement' := maislurp-client-erlang_tracking_summary_row_dto:maislurp-client-erlang_tracking_summary_row_dto(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time()
     }.

encode(#{ 'id' := Id,
          'campaign' := Campaign,
          'tags' := Tags,
          'metadata' := Metadata,
          'subject' := Subject,
          'output' := Output,
          'trackOpens' := TrackOpens,
          'trackClicks' := TrackClicks,
          'trackingHost' := TrackingHost,
          'recipientCount' := RecipientCount,
          'links' := Links,
          'htmlTemplate' := HtmlTemplate,
          'textTemplate' := TextTemplate,
          'engagement' := Engagement,
          'createdAt' := CreatedAt
        }) ->
    #{ 'id' => Id,
       'campaign' => Campaign,
       'tags' => Tags,
       'metadata' => Metadata,
       'subject' => Subject,
       'output' => Output,
       'trackOpens' => TrackOpens,
       'trackClicks' => TrackClicks,
       'trackingHost' => TrackingHost,
       'recipientCount' => RecipientCount,
       'links' => Links,
       'htmlTemplate' => HtmlTemplate,
       'textTemplate' => TextTemplate,
       'engagement' => Engagement,
       'createdAt' => CreatedAt
     }.
