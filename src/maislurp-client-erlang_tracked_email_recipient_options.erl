-module(maislurp-client-erlang_tracked_email_recipient_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracked_email_recipient_options/0]).

-type maislurp-client-erlang_tracked_email_recipient_options() ::
    #{ 'email' := binary(),
       'externalId' => binary(),
       'metadata' => maps:map()
     }.

encode(#{ 'email' := Email,
          'externalId' := ExternalId,
          'metadata' := Metadata
        }) ->
    #{ 'email' => Email,
       'externalId' => ExternalId,
       'metadata' => Metadata
     }.
