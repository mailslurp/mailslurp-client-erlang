-module(maislurp-client-erlang_page_ai_transform_result_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_page_ai_transform_result_projection/0]).

-type maislurp-client-erlang_page_ai_transform_result_projection() ::
    #{ 'content' => list(),
       'pageable' => maislurp-client-erlang_pageable_object:maislurp-client-erlang_pageable_object(),
       'columns' := list(),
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
          'columns' := Columns,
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
       'columns' => Columns,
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
