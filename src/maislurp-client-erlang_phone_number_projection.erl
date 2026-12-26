-module(maislurp-client-erlang_phone_number_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_phone_number_projection/0]).

-type maislurp-client-erlang_phone_number_projection() ::
    #{ 'tags' => list(),
       'phoneCountry' := binary(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'userId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'phoneNumber' := binary(),
       'providerLabel' => binary(),
       'lineType' => binary(),
       'carrierName' => binary(),
       'mobileCountryCode' => binary(),
       'mobileNetworkCode' => binary(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'tags' := Tags,
          'phoneCountry' := PhoneCountry,
          'createdAt' := CreatedAt,
          'userId' := UserId,
          'phoneNumber' := PhoneNumber,
          'providerLabel' := ProviderLabel,
          'lineType' := LineType,
          'carrierName' := CarrierName,
          'mobileCountryCode' := MobileCountryCode,
          'mobileNetworkCode' := MobileNetworkCode,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'tags' => Tags,
       'phoneCountry' => PhoneCountry,
       'createdAt' => CreatedAt,
       'userId' => UserId,
       'phoneNumber' => PhoneNumber,
       'providerLabel' => ProviderLabel,
       'lineType' => LineType,
       'carrierName' => CarrierName,
       'mobileCountryCode' => MobileCountryCode,
       'mobileNetworkCode' => MobileNetworkCode,
       'name' => Name,
       'id' => Id
     }.
