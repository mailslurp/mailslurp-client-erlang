-module(maislurp-client-erlang_phone_number_release_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_phone_number_release_projection/0]).

-type maislurp-client-erlang_phone_number_release_projection() ::
    #{ 'subscriptionSchedule' => binary(),
       'planCurrency' => binary(),
       'phoneCountry' := binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'phoneNumber' => binary(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'subscriptionSchedule' := SubscriptionSchedule,
          'planCurrency' := PlanCurrency,
          'phoneCountry' := PhoneCountry,
          'createdAt' := CreatedAt,
          'userId' := UserId,
          'phoneNumber' := PhoneNumber,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'subscriptionSchedule' => SubscriptionSchedule,
       'planCurrency' => PlanCurrency,
       'phoneCountry' => PhoneCountry,
       'createdAt' => CreatedAt,
       'userId' => UserId,
       'phoneNumber' => PhoneNumber,
       'name' => Name,
       'id' => Id
     }.
