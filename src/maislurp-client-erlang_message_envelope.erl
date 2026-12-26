-module(maislurp-client-erlang_message_envelope).

-export([encode/1]).

-export_type([maislurp-client-erlang_message_envelope/0]).

-type maislurp-client-erlang_message_envelope() ::
    #{ 'mailFrom' := binary(),
       'rcptTo' := list()
     }.

encode(#{ 'mailFrom' := MailFrom,
          'rcptTo' := RcptTo
        }) ->
    #{ 'mailFrom' => MailFrom,
       'rcptTo' => RcptTo
     }.
