-module(maislurp-client-erlang_page_agent_phone_number).

-export([encode/1]).

-export_type([maislurp-client-erlang_page_agent_phone_number/0]).

-type maislurp-client-erlang_page_agent_phone_number() ::
    #{ 'content' => list(),
       'pageable' => maislurp-client-erlang_pageable_object:maislurp-client-erlang_pageable_object(),
       'total' => integer(),
       'totalElements' := integer(),
       'totalPages' := integer(),
       'last' => boolean(),
       'number' => integer(),
       'sort' => maislurp-client-erlang_sort_object:maislurp-client-erlang_sort_object(),
       'first' => boolean(),
       'numberOfElements' => integer(),
       'size' => integer(),
       'empty' => boolean()
     }.

encode(#{ 'content' := Content,
          'pageable' := Pageable,
          'total' := Total,
          'totalElements' := TotalElements,
          'totalPages' := TotalPages,
          'last' := Last,
          'number' := Number,
          'sort' := Sort,
          'first' := First,
          'numberOfElements' := NumberOfElements,
          'size' := Size,
          'empty' := Empty
        }) ->
    #{ 'content' => Content,
       'pageable' => Pageable,
       'total' => Total,
       'totalElements' => TotalElements,
       'totalPages' => TotalPages,
       'last' => Last,
       'number' => Number,
       'sort' => Sort,
       'first' => First,
       'numberOfElements' => NumberOfElements,
       'size' => Size,
       'empty' => Empty
     }.
