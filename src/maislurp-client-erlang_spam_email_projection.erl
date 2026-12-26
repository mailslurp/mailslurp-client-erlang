-module(maislurp-client-erlang_spam_email_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_spam_email_projection/0]).

-type maislurp-client-erlang_spam_email_projection() ::
    #{ 'from' => binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'inboxId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'to' := binary(),
       'subjectSnippet' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'from' := From,
          'createdAt' := CreatedAt,
          'userId' := UserId,
          'inboxId' := InboxId,
          'to' := To,
          'subjectSnippet' := SubjectSnippet,
          'id' := Id
        }) ->
    #{ 'from' => From,
       'createdAt' => CreatedAt,
       'userId' => UserId,
       'inboxId' => InboxId,
       'to' => To,
       'subjectSnippet' => SubjectSnippet,
       'id' => Id
     }.
