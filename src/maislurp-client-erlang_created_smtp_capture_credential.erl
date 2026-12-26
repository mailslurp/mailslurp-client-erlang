-module(maislurp-client-erlang_created_smtp_capture_credential).

-export([encode/1]).

-export_type([maislurp-client-erlang_created_smtp_capture_credential/0]).

-type maislurp-client-erlang_created_smtp_capture_credential() ::
    #{ 'credential' := maislurp-client-erlang_smtp_capture_credential:maislurp-client-erlang_smtp_capture_credential(),
       'password' := binary()
     }.

encode(#{ 'credential' := Credential,
          'password' := Password
        }) ->
    #{ 'credential' => Credential,
       'password' => Password
     }.
