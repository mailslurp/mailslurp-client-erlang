-module(maislurp-client-erlang_untracked_link_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_untracked_link_dto/0]).

-type maislurp-client-erlang_untracked_link_dto() ::
    #{ 'originalUrl' := binary(),
       'reason' := binary()
     }.

encode(#{ 'originalUrl' := OriginalUrl,
          'reason' := Reason
        }) ->
    #{ 'originalUrl' => OriginalUrl,
       'reason' => Reason
     }.
