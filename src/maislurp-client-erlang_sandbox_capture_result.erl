-module(maislurp-client-erlang_sandbox_capture_result).

-export([encode/1]).

-export_type([maislurp-client-erlang_sandbox_capture_result/0]).

-type maislurp-client-erlang_sandbox_capture_result() ::
    #{ 'sentId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'sentId' := SentId
        }) ->
    #{ 'sentId' => SentId
     }.
