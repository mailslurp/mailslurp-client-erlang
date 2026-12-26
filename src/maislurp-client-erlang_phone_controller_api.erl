-module(maislurp-client-erlang_phone_controller_api).

-export([acquire_phone_pool_lease/3, acquire_phone_pool_lease/4,
         add_all_phone_numbers_to_phone_pool/2, add_all_phone_numbers_to_phone_pool/3,
         add_phone_number_tags/3, add_phone_number_tags/4,
         add_phone_numbers_to_phone_pool/3, add_phone_numbers_to_phone_pool/4,
         create_emergency_address/2, create_emergency_address/3,
         create_phone_number/2, create_phone_number/3,
         create_phone_pool/2, create_phone_pool/3,
         create_phone_provisioning_job/2, create_phone_provisioning_job/3,
         delete_all_phone_number/1, delete_all_phone_number/2,
         delete_emergency_address/2, delete_emergency_address/3,
         delete_phone_message_thread_items/3, delete_phone_message_thread_items/4,
         delete_phone_number/2, delete_phone_number/3,
         delete_phone_pool/2, delete_phone_pool/3,
         download_phone_number_media/2, download_phone_number_media/3,
         download_phone_number_media_base64/2, download_phone_number_media_base64/3,
         export_phone_numbers_csv/1, export_phone_numbers_csv/2,
         find_first_phone_number/1, find_first_phone_number/2,
         get_all_phone_message_threads/1, get_all_phone_message_threads/2,
         get_all_phone_number_releases/1, get_all_phone_number_releases/2,
         get_consent_status/1, get_consent_status/2,
         get_emergency_address/2, get_emergency_address/3,
         get_emergency_addresses/1, get_emergency_addresses/2,
         get_or_create_phone_pool/2, get_or_create_phone_pool/3,
         get_phone_message_thread_items/3, get_phone_message_thread_items/4,
         get_phone_message_threads/2, get_phone_message_threads/3,
         get_phone_number/2, get_phone_number/3,
         get_phone_number_by_name/2, get_phone_number_by_name/3,
         get_phone_number_by_phone_number/2, get_phone_number_by_phone_number/3,
         get_phone_number_line_type_intelligence/2, get_phone_number_line_type_intelligence/3,
         get_phone_number_media/2, get_phone_number_media/3,
         get_phone_number_media1/1, get_phone_number_media1/2,
         get_phone_number_media_by_id/2, get_phone_number_media_by_id/3,
         get_phone_number_release/2, get_phone_number_release/3,
         get_phone_number_tags/2, get_phone_number_tags/3,
         get_phone_numbers/1, get_phone_numbers/2,
         get_phone_plans/1, get_phone_plans/2,
         get_phone_plans_availability/1, get_phone_plans_availability/2,
         get_phone_pool/2, get_phone_pool/3,
         get_phone_pool_by_name/2, get_phone_pool_by_name/3,
         get_phone_pools/1, get_phone_pools/2,
         get_phone_provisioning_capabilities/2, get_phone_provisioning_capabilities/3,
         get_phone_provisioning_job/2, get_phone_provisioning_job/3,
         get_phone_sms_prepaid_credit/2, get_phone_sms_prepaid_credit/3,
         get_phone_sms_prepaid_credits/1, get_phone_sms_prepaid_credits/2,
         get_phone_summary/1, get_phone_summary/2,
         get_phone_tags/1, get_phone_tags/2,
         get_sent_sms_by_phone_number/2, get_sent_sms_by_phone_number/3,
         get_sms_by_phone_number/2, get_sms_by_phone_number/3,
         reassign_phone_number_release/2, reassign_phone_number_release/3,
         release_phone_pool_lease/3, release_phone_pool_lease/4,
         remove_phone_number_from_phone_pool/3, remove_phone_number_from_phone_pool/4,
         remove_phone_number_tags/3, remove_phone_number_tags/4,
         search_available_phone_numbers/2, search_available_phone_numbers/3,
         send_sms_from_phone_number/3, send_sms_from_phone_number/4,
         set_consent_status/2, set_consent_status/3,
         set_phone_favourited/3, set_phone_favourited/4,
         set_phone_number_tags/3, set_phone_number_tags/4,
         test_phone_number_send_sms/3, test_phone_number_send_sms/4,
         update_phone_number/3, update_phone_number/4,
         update_phone_pool/3, update_phone_pool/4,
         validate_phone_number/2, validate_phone_number/3]).

-define(BASE_URL, "").

%% @doc Acquire phone pool lease
%% Acquire an available phone number from the pool and mark it leased
-spec acquire_phone_pool_lease(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_acquire_phone_pool_lease_options:maislurp-client-erlang_acquire_phone_pool_lease_options()) -> {ok, maislurp-client-erlang_phone_pool_lease_dto:maislurp-client-erlang_phone_pool_lease_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
acquire_phone_pool_lease(Ctx, PoolId, MaislurpClientErlangAcquirePhonePoolLeaseOptions) ->
    acquire_phone_pool_lease(Ctx, PoolId, MaislurpClientErlangAcquirePhonePoolLeaseOptions, #{}).

-spec acquire_phone_pool_lease(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_acquire_phone_pool_lease_options:maislurp-client-erlang_acquire_phone_pool_lease_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_lease_dto:maislurp-client-erlang_phone_pool_lease_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
acquire_phone_pool_lease(Ctx, PoolId, MaislurpClientErlangAcquirePhonePoolLeaseOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/pools/", PoolId, "/leases"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangAcquirePhonePoolLeaseOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Add all phone numbers to phone pool
%% Add all active owned phone numbers to a pool
-spec add_all_phone_numbers_to_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_all_phone_numbers_to_phone_pool(Ctx, PoolId) ->
    add_all_phone_numbers_to_phone_pool(Ctx, PoolId, #{}).

-spec add_all_phone_numbers_to_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_all_phone_numbers_to_phone_pool(Ctx, PoolId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/pools/", PoolId, "/numbers/add-all"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Add phone number tags
%% Add one or more tags to a phone number
-spec add_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions) ->
    add_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, #{}).

-spec add_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/numbers/", PhoneNumberId, "/tags"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangPhoneNumberTagsOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Add phone numbers to phone pool
%% Add one or more owned phone numbers to a pool
-spec add_phone_numbers_to_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_add_phone_pool_numbers_options:maislurp-client-erlang_add_phone_pool_numbers_options()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_phone_numbers_to_phone_pool(Ctx, PoolId, MaislurpClientErlangAddPhonePoolNumbersOptions) ->
    add_phone_numbers_to_phone_pool(Ctx, PoolId, MaislurpClientErlangAddPhonePoolNumbersOptions, #{}).

-spec add_phone_numbers_to_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_add_phone_pool_numbers_options:maislurp-client-erlang_add_phone_pool_numbers_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
add_phone_numbers_to_phone_pool(Ctx, PoolId, MaislurpClientErlangAddPhonePoolNumbersOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/pools/", PoolId, "/numbers"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangAddPhonePoolNumbersOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Create an emergency address
%% Add an emergency address to a phone number
-spec create_emergency_address(ctx:ctx(), maislurp-client-erlang_create_emergency_address_options:maislurp-client-erlang_create_emergency_address_options()) -> {ok, maislurp-client-erlang_emergency_address:maislurp-client-erlang_emergency_address(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_emergency_address(Ctx, MaislurpClientErlangCreateEmergencyAddressOptions) ->
    create_emergency_address(Ctx, MaislurpClientErlangCreateEmergencyAddressOptions, #{}).

-spec create_emergency_address(ctx:ctx(), maislurp-client-erlang_create_emergency_address_options:maislurp-client-erlang_create_emergency_address_options(), maps:map()) -> {ok, maislurp-client-erlang_emergency_address:maislurp-client-erlang_emergency_address(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_emergency_address(Ctx, MaislurpClientErlangCreateEmergencyAddressOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/emergency-addresses"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreateEmergencyAddressOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Add phone number to your account. Only works if you have already added a plan and an initial phone number in your account and acknowledged the pricing and terms of service by enabling API phone creation.
%% Create a phone number. For accounts using prepaid API rentals, supply a UUID Idempotency-Key and X-Phone-Max-Amount in billing currency minor units. Retry the same request with the same key. A new key requests another purchase. Insufficient credit never triggers a card charge.
-spec create_phone_number(ctx:ctx(), maislurp-client-erlang_create_phone_number_options:maislurp-client-erlang_create_phone_number_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_number(Ctx, MaislurpClientErlangCreatePhoneNumberOptions) ->
    create_phone_number(Ctx, MaislurpClientErlangCreatePhoneNumberOptions, #{}).

-spec create_phone_number(ctx:ctx(), maislurp-client-erlang_create_phone_number_options:maislurp-client-erlang_create_phone_number_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_number(Ctx, MaislurpClientErlangCreatePhoneNumberOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreatePhoneNumberOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Create phone pool
%% Create a reusable pool of phone numbers for coordinated leasing
-spec create_phone_pool(ctx:ctx(), maislurp-client-erlang_create_phone_pool_options:maislurp-client-erlang_create_phone_pool_options()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_pool(Ctx, MaislurpClientErlangCreatePhonePoolOptions) ->
    create_phone_pool(Ctx, MaislurpClientErlangCreatePhonePoolOptions, #{}).

-spec create_phone_pool(ctx:ctx(), maislurp-client-erlang_create_phone_pool_options:maislurp-client-erlang_create_phone_pool_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_pool(Ctx, MaislurpClientErlangCreatePhonePoolOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/pools"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreatePhonePoolOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Create a phone provisioning job
%% Create an advanced phone provisioning job from shortlisted numbers
-spec create_phone_provisioning_job(ctx:ctx(), maislurp-client-erlang_create_phone_provisioning_job_options:maislurp-client-erlang_create_phone_provisioning_job_options()) -> {ok, maislurp-client-erlang_phone_provisioning_job_dto:maislurp-client-erlang_phone_provisioning_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_provisioning_job(Ctx, MaislurpClientErlangCreatePhoneProvisioningJobOptions) ->
    create_phone_provisioning_job(Ctx, MaislurpClientErlangCreatePhoneProvisioningJobOptions, #{}).

-spec create_phone_provisioning_job(ctx:ctx(), maislurp-client-erlang_create_phone_provisioning_job_options:maislurp-client-erlang_create_phone_provisioning_job_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_provisioning_job_dto:maislurp-client-erlang_phone_provisioning_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_phone_provisioning_job(Ctx, MaislurpClientErlangCreatePhoneProvisioningJobOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/provisioning/jobs"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreatePhoneProvisioningJobOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete all phone numbers
%% Remove all phone number from account
-spec delete_all_phone_number(ctx:ctx()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_all_phone_number(Ctx) ->
    delete_all_phone_number(Ctx, #{}).

-spec delete_all_phone_number(ctx:ctx(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_all_phone_number(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/numbers"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete an emergency address
%% Delete an emergency address
-spec delete_emergency_address(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_empty_response_dto:maislurp-client-erlang_empty_response_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_emergency_address(Ctx, AddressId) ->
    delete_emergency_address(Ctx, AddressId, #{}).

-spec delete_emergency_address(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_empty_response_dto:maislurp-client-erlang_empty_response_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_emergency_address(Ctx, AddressId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/emergency-addresses/", AddressId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete messages in a phone thread
%% Delete all messages in an SMS thread
-spec delete_phone_message_thread_items(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), binary()) -> {ok, maislurp-client-erlang_empty_response_dto:maislurp-client-erlang_empty_response_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber) ->
    delete_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber, #{}).

-spec delete_phone_message_thread_items(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), binary(), maps:map()) -> {ok, maislurp-client-erlang_empty_response_dto:maislurp-client-erlang_empty_response_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/numbers/", PhoneNumberId, "/message-threads/", OtherNumber, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete a phone number
%% Remove phone number from account
-spec delete_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_number(Ctx, PhoneNumberId) ->
    delete_phone_number(Ctx, PhoneNumberId, #{}).

-spec delete_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_number(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/numbers/", PhoneNumberId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete phone pool
%% Delete a phone pool and release any active leases from that pool
-spec delete_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_pool(Ctx, PoolId) ->
    delete_phone_pool(Ctx, PoolId, #{}).

-spec delete_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_phone_pool(Ctx, PoolId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/pools/", PoolId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc 
%% 
-spec download_phone_number_media(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
download_phone_number_media(Ctx, MediaId) ->
    download_phone_number_media(Ctx, MediaId, #{}).

-spec download_phone_number_media(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
download_phone_number_media(Ctx, MediaId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/media/", MediaId, "/bytes"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc 
%% 
-spec download_phone_number_media_base64(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
download_phone_number_media_base64(Ctx, MediaId) ->
    download_phone_number_media_base64(Ctx, MediaId, #{}).

-spec download_phone_number_media_base64(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
download_phone_number_media_base64(Ctx, MediaId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/media/", MediaId, "/base64"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Export phone numbers CSV
%% Download all active phone numbers for account as CSV
-spec export_phone_numbers_csv(ctx:ctx()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
export_phone_numbers_csv(Ctx) ->
    export_phone_numbers_csv(Ctx, #{}).

-spec export_phone_numbers_csv(ctx:ctx(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
export_phone_numbers_csv(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/csv"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Find the first matching phone number
%% Get the oldest phone number in your account that matches the optional filters. Instead of a 404, the result has present=false when no phone number matches. Set excludeLeased to skip phone numbers that hold an active phone pool lease.
-spec find_first_phone_number(ctx:ctx()) -> {ok, maislurp-client-erlang_optional_phone_number_dto:maislurp-client-erlang_optional_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
find_first_phone_number(Ctx) ->
    find_first_phone_number(Ctx, #{}).

-spec find_first_phone_number(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_optional_phone_number_dto:maislurp-client-erlang_optional_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
find_first_phone_number(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/first"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['phoneCountry', 'phoneVariant', 'lineType', 'providerLabel', 'tag', 'excludeLeased'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get the latest messages for all phones
%% List all message threads for all phones
-spec get_all_phone_message_threads(ctx:ctx()) -> {ok, maislurp-client-erlang_page_phone_message_thread_projection:maislurp-client-erlang_page_phone_message_thread_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_all_phone_message_threads(Ctx) ->
    get_all_phone_message_threads(Ctx, #{}).

-spec get_all_phone_message_threads(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_phone_message_thread_projection:maislurp-client-erlang_page_phone_message_thread_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_all_phone_message_threads(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/message-threads"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get all phone number releases
%% List released or deleted phone numbers
-spec get_all_phone_number_releases(ctx:ctx()) -> {ok, maislurp-client-erlang_page_phone_number_release_projection:maislurp-client-erlang_page_phone_number_release_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_all_phone_number_releases(Ctx) ->
    get_all_phone_number_releases(Ctx, #{}).

-spec get_all_phone_number_releases(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_phone_number_release_projection:maislurp-client-erlang_page_phone_number_release_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_all_phone_number_releases(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/releases"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get consent status
%% Get the status of phone usage consent
-spec get_consent_status(ctx:ctx()) -> {ok, maislurp-client-erlang_consent_status_dto:maislurp-client-erlang_consent_status_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_consent_status(Ctx) ->
    get_consent_status(Ctx, #{}).

-spec get_consent_status(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_consent_status_dto:maislurp-client-erlang_consent_status_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_consent_status(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/consent"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get an emergency address
%% Fetch an emergency address by ID
-spec get_emergency_address(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_emergency_address:maislurp-client-erlang_emergency_address(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_emergency_address(Ctx, AddressId) ->
    get_emergency_address(Ctx, AddressId, #{}).

-spec get_emergency_address(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_emergency_address:maislurp-client-erlang_emergency_address(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_emergency_address(Ctx, AddressId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/emergency-addresses/", AddressId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get emergency addresses
%% List emergency addresses
-spec get_emergency_addresses(ctx:ctx()) -> {ok, [maislurp-client-erlang_emergency_address_dto:maislurp-client-erlang_emergency_address_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_emergency_addresses(Ctx) ->
    get_emergency_addresses(Ctx, #{}).

-spec get_emergency_addresses(ctx:ctx(), maps:map()) -> {ok, [maislurp-client-erlang_emergency_address_dto:maislurp-client-erlang_emergency_address_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_emergency_addresses(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/emergency-addresses"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get or create phone pool
%% Get a phone pool by name or create it if it does not exist
-spec get_or_create_phone_pool(ctx:ctx(), maislurp-client-erlang_get_or_create_phone_pool_options:maislurp-client-erlang_get_or_create_phone_pool_options()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_or_create_phone_pool(Ctx, MaislurpClientErlangGetOrCreatePhonePoolOptions) ->
    get_or_create_phone_pool(Ctx, MaislurpClientErlangGetOrCreatePhonePoolOptions, #{}).

-spec get_or_create_phone_pool(ctx:ctx(), maislurp-client-erlang_get_or_create_phone_pool_options:maislurp-client-erlang_get_or_create_phone_pool_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_or_create_phone_pool(Ctx, MaislurpClientErlangGetOrCreatePhonePoolOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/pools/get-or-create"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangGetOrCreatePhonePoolOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get messages in a phone thread
%% List message thread messages for a phone message thread
-spec get_phone_message_thread_items(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), binary()) -> {ok, maislurp-client-erlang_page_phone_message_thread_item_projection:maislurp-client-erlang_page_phone_message_thread_item_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber) ->
    get_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber, #{}).

-spec get_phone_message_thread_items(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), binary(), maps:map()) -> {ok, maislurp-client-erlang_page_phone_message_thread_item_projection:maislurp-client-erlang_page_phone_message_thread_item_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_message_thread_items(Ctx, PhoneNumberId, OtherNumber, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, "/message-threads/", OtherNumber, ""],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get the latest message preview for a thread
%% List message threads for a phone
-spec get_phone_message_threads(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_page_phone_message_thread_projection:maislurp-client-erlang_page_phone_message_thread_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_message_threads(Ctx, PhoneNumberId) ->
    get_phone_message_threads(Ctx, PhoneNumberId, #{}).

-spec get_phone_message_threads(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_page_phone_message_thread_projection:maislurp-client-erlang_page_phone_message_thread_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_message_threads(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, "/message-threads"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a phone number by ID
%% Get a phone number by ID
-spec get_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number(Ctx, PhoneNumberId) ->
    get_phone_number(Ctx, PhoneNumberId, #{}).

-spec get_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a phone number by name
%% Get a phone number by name
-spec get_phone_number_by_name(ctx:ctx(), binary()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_by_name(Ctx, Name) ->
    get_phone_number_by_name(Ctx, Name, #{}).

-spec get_phone_number_by_name(ctx:ctx(), binary(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_by_name(Ctx, Name, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/by-name"],
    QS = lists:flatten([{<<"name">>, Name}])++maislurp-client-erlang_utils:optional_params([], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a phone number by phone number
%% Get a phone number by phone number
-spec get_phone_number_by_phone_number(ctx:ctx(), binary()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_by_phone_number(Ctx, PhoneNumber) ->
    get_phone_number_by_phone_number(Ctx, PhoneNumber, #{}).

-spec get_phone_number_by_phone_number(ctx:ctx(), binary(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_by_phone_number(Ctx, PhoneNumber, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/by-phone-number"],
    QS = lists:flatten([{<<"phoneNumber">>, PhoneNumber}])++maislurp-client-erlang_utils:optional_params([], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get line type intelligence for a phone number
%% Lookup line type intelligence for a phone number
-spec get_phone_number_line_type_intelligence(ctx:ctx(), maislurp-client-erlang_validate_phone_number_options:maislurp-client-erlang_validate_phone_number_options()) -> {ok, maislurp-client-erlang_phone_number_line_type_lookup_dto:maislurp-client-erlang_phone_number_line_type_lookup_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_line_type_intelligence(Ctx, MaislurpClientErlangValidatePhoneNumberOptions) ->
    get_phone_number_line_type_intelligence(Ctx, MaislurpClientErlangValidatePhoneNumberOptions, #{}).

-spec get_phone_number_line_type_intelligence(ctx:ctx(), maislurp-client-erlang_validate_phone_number_options:maislurp-client-erlang_validate_phone_number_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_line_type_lookup_dto:maislurp-client-erlang_phone_number_line_type_lookup_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_line_type_intelligence(Ctx, MaislurpClientErlangValidatePhoneNumberOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/validate/line-type-intelligence"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangValidatePhoneNumberOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc 
%% 
-spec get_phone_number_media(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_page_sms_message_media:maislurp-client-erlang_page_sms_message_media(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media(Ctx, PhoneNumberId) ->
    get_phone_number_media(Ctx, PhoneNumberId, #{}).

-spec get_phone_number_media(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_page_sms_message_media:maislurp-client-erlang_page_sms_message_media(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/", PhoneNumberId, "/media"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort', 'since', 'before', 'search'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc 
%% 
-spec get_phone_number_media1(ctx:ctx()) -> {ok, maislurp-client-erlang_page_sms_message_media:maislurp-client-erlang_page_sms_message_media(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media1(Ctx) ->
    get_phone_number_media1(Ctx, #{}).

-spec get_phone_number_media1(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_sms_message_media:maislurp-client-erlang_page_sms_message_media(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media1(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/media"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort', 'since', 'before', 'search'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc 
%% 
-spec get_phone_number_media_by_id(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_sms_message_media_dto:maislurp-client-erlang_sms_message_media_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media_by_id(Ctx, MediaId) ->
    get_phone_number_media_by_id(Ctx, MediaId, #{}).

-spec get_phone_number_media_by_id(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_sms_message_media_dto:maislurp-client-erlang_sms_message_media_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_media_by_id(Ctx, MediaId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/media/", MediaId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone number release
%% Get a released or deleted phone numbers
-spec get_phone_number_release(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_number_release_projection:maislurp-client-erlang_phone_number_release_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_release(Ctx, ReleaseId) ->
    get_phone_number_release(Ctx, ReleaseId, #{}).

-spec get_phone_number_release(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_release_projection:maislurp-client-erlang_phone_number_release_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_release(Ctx, ReleaseId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/releases/", ReleaseId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone number tags
%% Get tags for a specific phone number
-spec get_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [binary()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_tags(Ctx, PhoneNumberId) ->
    get_phone_number_tags(Ctx, PhoneNumberId, #{}).

-spec get_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [binary()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_number_tags(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, "/tags"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone numbers
%% List phone numbers for account
-spec get_phone_numbers(ctx:ctx()) -> {ok, maislurp-client-erlang_page_phone_number_projection:maislurp-client-erlang_page_phone_number_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_numbers(Ctx) ->
    get_phone_numbers(Ctx, #{}).

-spec get_phone_numbers(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_phone_number_projection:maislurp-client-erlang_page_phone_number_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_numbers(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['phoneCountry', 'lineType', 'carrierName', 'mobileCountryCode', 'mobileNetworkCode', 'providerLabel', 'page', 'size', 'sort', 'since', 'before', 'search', 'tag', 'include', 'favourite'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone plans
%% Get phone number plans
-spec get_phone_plans(ctx:ctx()) -> {ok, [maislurp-client-erlang_phone_plan_dto:maislurp-client-erlang_phone_plan_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_plans(Ctx) ->
    get_phone_plans(Ctx, #{}).

-spec get_phone_plans(ctx:ctx(), maps:map()) -> {ok, [maislurp-client-erlang_phone_plan_dto:maislurp-client-erlang_phone_plan_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_plans(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/plans"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone plans availability
%% 
-spec get_phone_plans_availability(ctx:ctx()) -> {ok, maislurp-client-erlang_phone_plan_availability:maislurp-client-erlang_phone_plan_availability(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_plans_availability(Ctx) ->
    get_phone_plans_availability(Ctx, #{}).

-spec get_phone_plans_availability(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_phone_plan_availability:maislurp-client-erlang_phone_plan_availability(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_plans_availability(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/plans/availability"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone pool
%% Get phone pool details by ID
-spec get_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pool(Ctx, PoolId) ->
    get_phone_pool(Ctx, PoolId, #{}).

-spec get_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pool(Ctx, PoolId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/pools/", PoolId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone pool by name
%% Get phone pool details by name
-spec get_phone_pool_by_name(ctx:ctx(), binary()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pool_by_name(Ctx, Name) ->
    get_phone_pool_by_name(Ctx, Name, #{}).

-spec get_phone_pool_by_name(ctx:ctx(), binary(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pool_by_name(Ctx, Name, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/pools/by-name"],
    QS = lists:flatten([{<<"name">>, Name}])++maislurp-client-erlang_utils:optional_params([], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone pools
%% List phone pools for the authenticated user
-spec get_phone_pools(ctx:ctx()) -> {ok, [maislurp-client-erlang_phone_pool_dto:maislurp-client-erlang_phone_pool_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pools(Ctx) ->
    get_phone_pools(Ctx, #{}).

-spec get_phone_pools(ctx:ctx(), maps:map()) -> {ok, [maislurp-client-erlang_phone_pool_dto:maislurp-client-erlang_phone_pool_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_pools(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/pools"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone provisioning capabilities
%% Get supported provider-country variant capabilities for advanced provisioning
-spec get_phone_provisioning_capabilities(ctx:ctx(), binary()) -> {ok, maislurp-client-erlang_phone_provider_capabilities_result:maislurp-client-erlang_phone_provider_capabilities_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_provisioning_capabilities(Ctx, PhoneCountry) ->
    get_phone_provisioning_capabilities(Ctx, PhoneCountry, #{}).

-spec get_phone_provisioning_capabilities(ctx:ctx(), binary(), maps:map()) -> {ok, maislurp-client-erlang_phone_provider_capabilities_result:maislurp-client-erlang_phone_provider_capabilities_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_provisioning_capabilities(Ctx, PhoneCountry, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/provisioning/capabilities"],
    QS = lists:flatten([{<<"phoneCountry">>, PhoneCountry}])++maislurp-client-erlang_utils:optional_params(['providerLabel'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone provisioning job
%% Get advanced phone provisioning job status
-spec get_phone_provisioning_job(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_provisioning_job_dto:maislurp-client-erlang_phone_provisioning_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_provisioning_job(Ctx, JobId) ->
    get_phone_provisioning_job(Ctx, JobId, #{}).

-spec get_phone_provisioning_job(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_provisioning_job_dto:maislurp-client-erlang_phone_provisioning_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_provisioning_job(Ctx, JobId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/provisioning/jobs/", JobId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get SMS prepaid credit
%% Get a specific SMS prepaid credit balance for the authenticated account
-spec get_phone_sms_prepaid_credit(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_sms_prepaid_credit_dto:maislurp-client-erlang_phone_sms_prepaid_credit_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_sms_prepaid_credit(Ctx, CreditId) ->
    get_phone_sms_prepaid_credit(Ctx, CreditId, #{}).

-spec get_phone_sms_prepaid_credit(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_sms_prepaid_credit_dto:maislurp-client-erlang_phone_sms_prepaid_credit_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_sms_prepaid_credit(Ctx, CreditId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/sms-prepaid-credits/", CreditId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get SMS prepaid credits
%% List SMS prepaid credits for the authenticated account
-spec get_phone_sms_prepaid_credits(ctx:ctx()) -> {ok, maislurp-client-erlang_phone_sms_prepaid_credits_dto:maislurp-client-erlang_phone_sms_prepaid_credits_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_sms_prepaid_credits(Ctx) ->
    get_phone_sms_prepaid_credits(Ctx, #{}).

-spec get_phone_sms_prepaid_credits(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_phone_sms_prepaid_credits_dto:maislurp-client-erlang_phone_sms_prepaid_credits_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_sms_prepaid_credits(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/sms-prepaid-credits"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone summary
%% Get overview of assigned phones
-spec get_phone_summary(ctx:ctx()) -> {ok, maislurp-client-erlang_phone_summary_dto:maislurp-client-erlang_phone_summary_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_summary(Ctx) ->
    get_phone_summary(Ctx, #{}).

-spec get_phone_summary(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_phone_summary_dto:maislurp-client-erlang_phone_summary_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_summary(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/summary"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get phone tags
%% List all unique tags used by your phone numbers
-spec get_phone_tags(ctx:ctx()) -> {ok, [binary()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_tags(Ctx) ->
    get_phone_tags(Ctx, #{}).

-spec get_phone_tags(ctx:ctx(), maps:map()) -> {ok, [binary()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_phone_tags(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/tags"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['search'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List sent TXT messages for a phone number
%% Get sent SMS messages for a phone number
-spec get_sent_sms_by_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_page_sent_sms_projection:maislurp-client-erlang_page_sent_sms_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_sent_sms_by_phone_number(Ctx, PhoneNumberId) ->
    get_sent_sms_by_phone_number(Ctx, PhoneNumberId, #{}).

-spec get_sent_sms_by_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_page_sent_sms_projection:maislurp-client-erlang_page_sent_sms_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_sent_sms_by_phone_number(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, "/sms-sent"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort', 'since', 'before', 'search'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List SMS messages for a phone number
%% Get SMS messages for a phone number
-spec get_sms_by_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_page_sms_projection:maislurp-client-erlang_page_sms_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_sms_by_phone_number(Ctx, PhoneNumberId) ->
    get_sms_by_phone_number(Ctx, PhoneNumberId, #{}).

-spec get_sms_by_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_page_sms_projection:maislurp-client-erlang_page_sms_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_sms_by_phone_number(Ctx, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/numbers/", PhoneNumberId, "/sms"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort', 'unreadOnly', 'since', 'before', 'search', 'favourite'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Reassign phone number release
%% Reassign phone number that was released or deleted
-spec reassign_phone_number_release(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
reassign_phone_number_release(Ctx, ReleaseId) ->
    reassign_phone_number_release(Ctx, ReleaseId, #{}).

-spec reassign_phone_number_release(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
reassign_phone_number_release(Ctx, ReleaseId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/phone/releases/", ReleaseId, "/reassign"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Release phone pool lease
%% Release an active phone pool lease
-spec release_phone_pool_lease(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
release_phone_pool_lease(Ctx, PoolId, LeaseId) ->
    release_phone_pool_lease(Ctx, PoolId, LeaseId, #{}).

-spec release_phone_pool_lease(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
release_phone_pool_lease(Ctx, PoolId, LeaseId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/pools/", PoolId, "/leases/", LeaseId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Remove phone number from phone pool
%% Remove a phone number from a pool. If the number is leased from this pool the lease is released.
-spec remove_phone_number_from_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
remove_phone_number_from_phone_pool(Ctx, PoolId, PhoneNumberId) ->
    remove_phone_number_from_phone_pool(Ctx, PoolId, PhoneNumberId, #{}).

-spec remove_phone_number_from_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
remove_phone_number_from_phone_pool(Ctx, PoolId, PhoneNumberId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/pools/", PoolId, "/numbers/", PhoneNumberId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Remove phone number tags
%% Remove one or more tags from a phone number
-spec remove_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
remove_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions) ->
    remove_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, #{}).

-spec remove_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
remove_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/phone/numbers/", PhoneNumberId, "/tags"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangPhoneNumberTagsOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Search available phone numbers
%% Search available numbers for advanced provisioning
-spec search_available_phone_numbers(ctx:ctx(), maislurp-client-erlang_search_available_phone_numbers_options:maislurp-client-erlang_search_available_phone_numbers_options()) -> {ok, maislurp-client-erlang_available_phone_numbers_result:maislurp-client-erlang_available_phone_numbers_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
search_available_phone_numbers(Ctx, MaislurpClientErlangSearchAvailablePhoneNumbersOptions) ->
    search_available_phone_numbers(Ctx, MaislurpClientErlangSearchAvailablePhoneNumbersOptions, #{}).

-spec search_available_phone_numbers(ctx:ctx(), maislurp-client-erlang_search_available_phone_numbers_options:maislurp-client-erlang_search_available_phone_numbers_options(), maps:map()) -> {ok, maislurp-client-erlang_available_phone_numbers_result:maislurp-client-erlang_available_phone_numbers_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
search_available_phone_numbers(Ctx, MaislurpClientErlangSearchAvailablePhoneNumbersOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/provisioning/search"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangSearchAvailablePhoneNumbersOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Send TXT message from a phone number
%% Send SMS from a phone number
-spec send_sms_from_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_sms_send_options:maislurp-client-erlang_sms_send_options()) -> {ok, maislurp-client-erlang_sent_sms_dto:maislurp-client-erlang_sent_sms_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
send_sms_from_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangSmsSendOptions) ->
    send_sms_from_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangSmsSendOptions, #{}).

-spec send_sms_from_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_sms_send_options:maislurp-client-erlang_sms_send_options(), maps:map()) -> {ok, maislurp-client-erlang_sent_sms_dto:maislurp-client-erlang_sent_sms_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
send_sms_from_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangSmsSendOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/numbers/", PhoneNumberId, "/sms"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangSmsSendOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Set consent status
%% Give or revoke consent for phone usage
-spec set_consent_status(ctx:ctx(), boolean()) -> {ok, maislurp-client-erlang_consent_status_dto:maislurp-client-erlang_consent_status_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_consent_status(Ctx, Agree) ->
    set_consent_status(Ctx, Agree, #{}).

-spec set_consent_status(ctx:ctx(), boolean(), maps:map()) -> {ok, maislurp-client-erlang_consent_status_dto:maislurp-client-erlang_consent_status_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_consent_status(Ctx, Agree, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/consent"],
    QS = lists:flatten([{<<"agree">>, Agree}])++maislurp-client-erlang_utils:optional_params([], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Set phone favourited state
%% Set and return new favorite state for a phone
-spec set_phone_favourited(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_set_phone_favourited_options:maislurp-client-erlang_set_phone_favourited_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_phone_favourited(Ctx, PhoneNumberId, MaislurpClientErlangSetPhoneFavouritedOptions) ->
    set_phone_favourited(Ctx, PhoneNumberId, MaislurpClientErlangSetPhoneFavouritedOptions, #{}).

-spec set_phone_favourited(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_set_phone_favourited_options:maislurp-client-erlang_set_phone_favourited_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_phone_favourited(Ctx, PhoneNumberId, MaislurpClientErlangSetPhoneFavouritedOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/phone/numbers/", PhoneNumberId, "/favourite"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangSetPhoneFavouritedOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Set phone number tags
%% Replace all tags on a phone number
-spec set_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions) ->
    set_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, #{}).

-spec set_phone_number_tags(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_phone_number_tags_options:maislurp-client-erlang_phone_number_tags_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_phone_number_tags(Ctx, PhoneNumberId, MaislurpClientErlangPhoneNumberTagsOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/phone/numbers/", PhoneNumberId, "/tags"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangPhoneNumberTagsOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Test sending an SMS to a number
%% Test a phone number by sending an SMS to it. NOTE this is only for internal use to check that a phone number is working. For end-to-end phone testing see https://docs.mailslurp.com/txt-sms/
-spec test_phone_number_send_sms(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_test_phone_number_options:maislurp-client-erlang_test_phone_number_options()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
test_phone_number_send_sms(Ctx, PhoneNumberId, MaislurpClientErlangTestPhoneNumberOptions) ->
    test_phone_number_send_sms(Ctx, PhoneNumberId, MaislurpClientErlangTestPhoneNumberOptions, #{}).

-spec test_phone_number_send_sms(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_test_phone_number_options:maislurp-client-erlang_test_phone_number_options(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
test_phone_number_send_sms(Ctx, PhoneNumberId, MaislurpClientErlangTestPhoneNumberOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/numbers/", PhoneNumberId, "/test"],
    QS = [],
    Headers = []++maislurp-client-erlang_utils:optional_params(['x-test-id'], _OptionalParams),
    Body1 = MaislurpClientErlangTestPhoneNumberOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Update a phone number
%% Set field for phone number
-spec update_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_phone_number_options:maislurp-client-erlang_update_phone_number_options()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangUpdatePhoneNumberOptions) ->
    update_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangUpdatePhoneNumberOptions, #{}).

-spec update_phone_number(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_phone_number_options:maislurp-client-erlang_update_phone_number_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_dto:maislurp-client-erlang_phone_number_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_phone_number(Ctx, PhoneNumberId, MaislurpClientErlangUpdatePhoneNumberOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/phone/numbers/", PhoneNumberId, ""],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangUpdatePhoneNumberOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Update phone pool
%% Update phone pool metadata such as name or description
-spec update_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_phone_pool_options:maislurp-client-erlang_update_phone_pool_options()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_phone_pool(Ctx, PoolId, MaislurpClientErlangUpdatePhonePoolOptions) ->
    update_phone_pool(Ctx, PoolId, MaislurpClientErlangUpdatePhonePoolOptions, #{}).

-spec update_phone_pool(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_phone_pool_options:maislurp-client-erlang_update_phone_pool_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_pool_detail_dto:maislurp-client-erlang_phone_pool_detail_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_phone_pool(Ctx, PoolId, MaislurpClientErlangUpdatePhonePoolOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/phone/pools/", PoolId, ""],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangUpdatePhonePoolOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Verify validity of a phone number
%% Validate a phone number
-spec validate_phone_number(ctx:ctx(), maislurp-client-erlang_validate_phone_number_options:maislurp-client-erlang_validate_phone_number_options()) -> {ok, maislurp-client-erlang_phone_number_validation_dto:maislurp-client-erlang_phone_number_validation_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
validate_phone_number(Ctx, MaislurpClientErlangValidatePhoneNumberOptions) ->
    validate_phone_number(Ctx, MaislurpClientErlangValidatePhoneNumberOptions, #{}).

-spec validate_phone_number(ctx:ctx(), maislurp-client-erlang_validate_phone_number_options:maislurp-client-erlang_validate_phone_number_options(), maps:map()) -> {ok, maislurp-client-erlang_phone_number_validation_dto:maislurp-client-erlang_phone_number_validation_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
validate_phone_number(Ctx, MaislurpClientErlangValidatePhoneNumberOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/phone/validate"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangValidatePhoneNumberOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).


