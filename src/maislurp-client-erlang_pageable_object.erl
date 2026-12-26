-module(maislurp-client-erlang_pageable_object).

-export([encode/1]).

-export_type([maislurp-client-erlang_pageable_object/0]).

-type maislurp-client-erlang_pageable_object() ::
    #{ 'offset' => integer(),
       'paged' => boolean(),
       'pageNumber' => integer(),
       'pageSize' => integer(),
       'sort' => maislurp-client-erlang_sort_object:maislurp-client-erlang_sort_object(),
       'unpaged' => boolean()
     }.

encode(#{ 'offset' := Offset,
          'paged' := Paged,
          'pageNumber' := PageNumber,
          'pageSize' := PageSize,
          'sort' := Sort,
          'unpaged' := Unpaged
        }) ->
    #{ 'offset' => Offset,
       'paged' => Paged,
       'pageNumber' => PageNumber,
       'pageSize' => PageSize,
       'sort' => Sort,
       'unpaged' => Unpaged
     }.
