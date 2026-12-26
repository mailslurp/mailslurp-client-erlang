-module(maislurp-client-erlang_optional_phone_number_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_optional_phone_number_dto/0]).

-type maislurp-client-erlang_optional_phone_number_dto() ::
    #{ 'present' := boolean(),
       'phoneNumber' => maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto()
     }.

encode(#{ 'present' := Present,
          'phoneNumber' := PhoneNumber
        }) ->
    #{ 'present' => Present,
       'phoneNumber' => PhoneNumber
     }.
