-module(maislurp-client-erlang_device_preview_capture_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_capture_options/0]).

-type maislurp-client-erlang_device_preview_capture_options() ::
    #{ 'inboxList' => boolean()
     }.

encode(#{ 'inboxList' := InboxList
        }) ->
    #{ 'inboxList' => InboxList
     }.
