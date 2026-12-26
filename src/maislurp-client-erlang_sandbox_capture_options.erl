-module(maislurp-client-erlang_sandbox_capture_options).

-export([encode/1]).

-export_type([maislurp-client-erlang_sandbox_capture_options/0]).

-type maislurp-client-erlang_sandbox_capture_options() ::
    #{ 'submissionId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'mailFrom' := binary(),
       'rcptTo' := list(),
       'data' := maislurp-client-erlang_byte_array:maislurp-client-erlang_byte_array()
     }.

encode(#{ 'submissionId' := SubmissionId,
          'mailFrom' := MailFrom,
          'rcptTo' := RcptTo,
          'data' := Data
        }) ->
    #{ 'submissionId' => SubmissionId,
       'mailFrom' => MailFrom,
       'rcptTo' => RcptTo,
       'data' => Data
     }.
