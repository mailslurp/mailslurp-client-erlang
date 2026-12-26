-module(maislurp-client-erlang_sent_email_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_sent_email_projection/0]).

-type maislurp-client-erlang_sent_email_projection() ::
    #{ 'from' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'threadId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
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
       'messageId' => binary(),
       'inReplyTo' => binary(),
       'virtualSend' := boolean(),
       'sender' => maislurp-client-erlang_sender:maislurp-client-erlang_sender(),
       'bodyMD5Hash' => binary()
     }.

encode(#{ 'from' := From,
          'id' := Id,
          'threadId' := ThreadId,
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
          'messageId' := MessageId,
          'inReplyTo' := InReplyTo,
          'virtualSend' := VirtualSend,
          'sender' := Sender,
          'bodyMD5Hash' := BodyMD5Hash
        }) ->
    #{ 'from' => From,
       'id' => Id,
       'threadId' => ThreadId,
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
       'messageId' => MessageId,
       'inReplyTo' => InReplyTo,
       'virtualSend' => VirtualSend,
       'sender' => Sender,
       'bodyMD5Hash' => BodyMD5Hash
     }.
