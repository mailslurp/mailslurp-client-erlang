-module(maislurp-client-erlang_email_draft_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_email_draft_projection/0]).

-type maislurp-client-erlang_email_draft_projection() ::
    #{ 'from' => binary(),
       'recipients' => maislurp-client-erlang_email_recipients:maislurp-client-erlang_email_recipients(),
       'attachments' => list(),
       'subject' => binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'inboxId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'to' => list(),
       'textExcerpt' => binary(),
       'bodyExcerpt' => binary(),
       'cc' => list(),
       'bcc' => list(),
       'updatedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'sender' => maislurp-client-erlang_sender:maislurp-client-erlang_sender(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'from' := From,
          'recipients' := Recipients,
          'attachments' := Attachments,
          'subject' := Subject,
          'createdAt' := CreatedAt,
          'userId' := UserId,
          'inboxId' := InboxId,
          'to' := To,
          'textExcerpt' := TextExcerpt,
          'bodyExcerpt' := BodyExcerpt,
          'cc' := Cc,
          'bcc' := Bcc,
          'updatedAt' := UpdatedAt,
          'sender' := Sender,
          'id' := Id
        }) ->
    #{ 'from' => From,
       'recipients' => Recipients,
       'attachments' => Attachments,
       'subject' => Subject,
       'createdAt' => CreatedAt,
       'userId' => UserId,
       'inboxId' => InboxId,
       'to' => To,
       'textExcerpt' => TextExcerpt,
       'bodyExcerpt' => BodyExcerpt,
       'cc' => Cc,
       'bcc' => Bcc,
       'updatedAt' => UpdatedAt,
       'sender' => Sender,
       'id' => Id
     }.
