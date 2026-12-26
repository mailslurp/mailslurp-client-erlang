-module(maislurp-client-erlang_update_tracked_email_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_update_tracked_email_options/0]).

-type maislurp-client-erlang_update_tracked_email_options() ::
    #{ 'tags' => list(),
       'metadata' => maps:map(),
       'campaign' => binary(),
       'stopped' => boolean()
     }.

encode(#{ 'tags' := Tags,
          'metadata' := Metadata,
          'campaign' := Campaign,
          'stopped' := Stopped
        }) ->
    #{ 'tags' => Tags,
       'metadata' => Metadata,
       'campaign' => Campaign,
       'stopped' => Stopped
     }.
