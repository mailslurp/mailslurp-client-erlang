-module(maislurp-client-erlang_device_preview_rect_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_rect_dto/0]).

-type maislurp-client-erlang_device_preview_rect_dto() ::
    #{ 'x' := integer(),
       'y' := integer(),
       'width' := integer(),
       'height' := integer()
     }.

encode(#{ 'x' := X,
          'y' := Y,
          'width' := Width,
          'height' := Height
        }) ->
    #{ 'x' => X,
       'y' => Y,
       'width' => Width,
       'height' => Height
     }.
