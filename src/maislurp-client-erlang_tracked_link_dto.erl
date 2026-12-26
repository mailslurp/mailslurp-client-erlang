-module(maislurp-client-erlang_tracked_link_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_tracked_link_dto/0]).

-type maislurp-client-erlang_tracked_link_dto() ::
    #{ 'index' := integer(),
       'originalUrl' := binary()
     }.

encode(#{ 'index' := Index,
          'originalUrl' := OriginalUrl
        }) ->
    #{ 'index' => Index,
       'originalUrl' => OriginalUrl
     }.
