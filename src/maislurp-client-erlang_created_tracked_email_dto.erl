-module(maislurp-client-erlang_created_tracked_email_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_created_tracked_email_dto/0]).

-type maislurp-client-erlang_created_tracked_email_dto() ::
    #{ 'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'recipient' := binary(),
       'token' := binary(),
       'pixelUrl' => binary(),
       'pixelHtml' => binary(),
       'html' => binary(),
       'text' => binary()
     }.

encode(#{ 'id' := Id,
          'recipient' := Recipient,
          'token' := Token,
          'pixelUrl' := PixelUrl,
          'pixelHtml' := PixelHtml,
          'html' := Html,
          'text' := Text
        }) ->
    #{ 'id' => Id,
       'recipient' => Recipient,
       'token' => Token,
       'pixelUrl' => PixelUrl,
       'pixelHtml' => PixelHtml,
       'html' => Html,
       'text' => Text
     }.
