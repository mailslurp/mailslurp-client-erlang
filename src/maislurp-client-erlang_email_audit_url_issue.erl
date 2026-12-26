-module(maislurp-client-erlang_email_audit_url_issue).

-export([encode/1]).

-export_type([maislurp-client-erlang_email_audit_url_issue/0]).

-type maislurp-client-erlang_email_audit_url_issue() ::
    #{ 'url' := binary(),
       'statusCode' => integer(),
       'message' := binary(),
       'kind' => binary()
     }.

encode(#{ 'url' := Url,
          'statusCode' := StatusCode,
          'message' := Message,
          'kind' := Kind
        }) ->
    #{ 'url' => Url,
       'statusCode' => StatusCode,
       'message' => Message,
       'kind' => Kind
     }.
