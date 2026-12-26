-module(maislurp-client-erlang_message_mime_part).

-export([encode/1]).

-export_type([maislurp-client-erlang_message_mime_part/0]).

-type maislurp-client-erlang_message_mime_part() ::
    #{ 'index' := integer(),
       'contentType' := binary(),
       'filename' => binary(),
       'contentId' => binary(),
       'disposition' => binary(),
       'charset' => binary(),
       'startLine' => integer(),
       'endLine' => integer()
     }.

encode(#{ 'index' := Index,
          'contentType' := ContentType,
          'filename' := Filename,
          'contentId' := ContentId,
          'disposition' := Disposition,
          'charset' := Charset,
          'startLine' := StartLine,
          'endLine' := EndLine
        }) ->
    #{ 'index' => Index,
       'contentType' => ContentType,
       'filename' => Filename,
       'contentId' => ContentId,
       'disposition' => Disposition,
       'charset' => Charset,
       'startLine' => StartLine,
       'endLine' => EndLine
     }.
