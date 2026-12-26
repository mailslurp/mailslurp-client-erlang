-module(maislurp-client-erlang_message_mime).

-export([encode/1]).

-export_type([maislurp-client-erlang_message_mime/0]).

-type maislurp-client-erlang_message_mime() ::
    #{ 'parts' := list(),
       'envelope' => maislurp-client-erlang_message_envelope:maislurp-client-erlang_message_envelope(),
       'visibleRecipients' := list()
     }.

encode(#{ 'parts' := Parts,
          'envelope' := Envelope,
          'visibleRecipients' := VisibleRecipients
        }) ->
    #{ 'parts' => Parts,
       'envelope' => Envelope,
       'visibleRecipients' => VisibleRecipients
     }.
