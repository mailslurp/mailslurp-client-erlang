-module(maislurp-client-erlang_totp_device_projection).

-export([encode/1]).

-export_type([maislurp-client-erlang_totp_device_projection/0]).

-type maislurp-client-erlang_totp_device_projection() ::
    #{ 'digits' => integer(),
       'algorithm' => binary(),
       'period' => integer(),
       'createdAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'username' => binary(),
       'updatedAt' := maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'expiresAt' => maislurp-client-erlang_date_time:maislurp-client-erlang_date_time(),
       'issuer' => binary(),
       'name' => binary(),
       'id' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'digits' := Digits,
          'algorithm' := Algorithm,
          'period' := Period,
          'createdAt' := CreatedAt,
          'username' := Username,
          'updatedAt' := UpdatedAt,
          'expiresAt' := ExpiresAt,
          'issuer' := Issuer,
          'name' := Name,
          'id' := Id
        }) ->
    #{ 'digits' => Digits,
       'algorithm' => Algorithm,
       'period' => Period,
       'createdAt' => CreatedAt,
       'username' => Username,
       'updatedAt' => UpdatedAt,
       'expiresAt' => ExpiresAt,
       'issuer' => Issuer,
       'name' => Name,
       'id' => Id
     }.
