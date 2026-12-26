-module(maislurp-client-erlang_ai_controller_api).

-export([assert_ai_message/2, assert_ai_message/3,
         create_transformer/2, create_transformer/3,
         create_transformer_mappings/2, create_transformer_mappings/3,
         delete_all_transformer_mappings/1, delete_all_transformer_mappings/2,
         delete_transformer/2, delete_transformer/3,
         delete_transformer_mapping/2, delete_transformer_mapping/3,
         delete_transformer_result/2, delete_transformer_result/3,
         delete_transformer_results/1, delete_transformer_results/2,
         delete_transformers/1, delete_transformers/2,
         export_transformer_results/2, export_transformer_results/3,
         extract_ai_message/2, extract_ai_message/3,
         generate_structured_content_from_attachment/2, generate_structured_content_from_attachment/3,
         generate_structured_content_from_email/2, generate_structured_content_from_email/3,
         generate_structured_content_from_sms/2, generate_structured_content_from_sms/3,
         get_ai_message_models/1, get_ai_message_models/2,
         get_export_transformer_results_job/2, get_export_transformer_results_job/3,
         get_transformer/2, get_transformer/3,
         get_transformer_mapping/2, get_transformer_mapping/3,
         get_transformer_mappings/1, get_transformer_mappings/2,
         get_transformer_result/2, get_transformer_result/3,
         get_transformer_results/1, get_transformer_results/2,
         get_transformer_results_table/3, get_transformer_results_table/4,
         get_transformers/1, get_transformers/2,
         invoke_transformer/2, invoke_transformer/3,
         test_transformer_mapping_match/2, test_transformer_mapping_match/3,
         update_transformer/3, update_transformer/4,
         validate_structured_output_schema/2, validate_structured_output_schema/3,
         wait_for_ai_message/2, wait_for_ai_message/3,
         wait_for_ai_messages/2, wait_for_ai_messages/3]).

-define(BASE_URL, "").

%% @doc Check named natural-language assertions against an existing email or SMS
%% Check named natural-language assertions against an existing email or SMS. Returns PASS, FAIL, INCONCLUSIVE or a distinct operational status. Idempotency-Key enables 15-minute retry deduplication; reuse it only for an identical logical request.
-spec assert_ai_message(ctx:ctx(), maislurp-client-erlang_assert_ai_message_options:maislurp-client-erlang_assert_ai_message_options()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
assert_ai_message(Ctx, MaislurpClientErlangAssertAiMessageOptions) ->
    assert_ai_message(Ctx, MaislurpClientErlangAssertAiMessageOptions, #{}).

-spec assert_ai_message(ctx:ctx(), maislurp-client-erlang_assert_ai_message_options:maislurp-client-erlang_assert_ai_message_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
assert_ai_message(Ctx, MaislurpClientErlangAssertAiMessageOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/messages/assert"],
    QS = [],
    Headers = []++maislurp-client-erlang_utils:optional_params(['Idempotency-Key'], _OptionalParams),
    Body1 = MaislurpClientErlangAssertAiMessageOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Create a transformer for reuse in automations
%% Save an AI transform instructions and schema for use with webhooks and automations
-spec create_transformer(ctx:ctx(), maislurp-client-erlang_ai_transform_create_options:maislurp-client-erlang_ai_transform_create_options()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_transformer(Ctx, MaislurpClientErlangAiTransformCreateOptions) ->
    create_transformer(Ctx, MaislurpClientErlangAiTransformCreateOptions, #{}).

-spec create_transformer(ctx:ctx(), maislurp-client-erlang_ai_transform_create_options:maislurp-client-erlang_ai_transform_create_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_transformer(Ctx, MaislurpClientErlangAiTransformCreateOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangAiTransformCreateOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Create transformer mapping
%% Create AI transformer mappings to other entities
-spec create_transformer_mappings(ctx:ctx(), maislurp-client-erlang_create_ai_transformer_mapping_options:maislurp-client-erlang_create_ai_transformer_mapping_options()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_dto:maislurp-client-erlang_a_i_transform_mapping_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_transformer_mappings(Ctx, MaislurpClientErlangCreateAiTransformerMappingOptions) ->
    create_transformer_mappings(Ctx, MaislurpClientErlangCreateAiTransformerMappingOptions, #{}).

-spec create_transformer_mappings(ctx:ctx(), maislurp-client-erlang_create_ai_transformer_mapping_options:maislurp-client-erlang_create_ai_transformer_mapping_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_dto:maislurp-client-erlang_a_i_transform_mapping_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_transformer_mappings(Ctx, MaislurpClientErlangCreateAiTransformerMappingOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer/mappings"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreateAiTransformerMappingOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete all transformer mapping
%% Delete all AI transformer mappings
-spec delete_all_transformer_mappings(ctx:ctx()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_all_transformer_mappings(Ctx) ->
    delete_all_transformer_mappings(Ctx, #{}).

-spec delete_all_transformer_mappings(ctx:ctx(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_all_transformer_mappings(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer/mappings"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete a transformer
%% Delete an AI transformer and schemas by ID
-spec delete_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer(Ctx, Id) ->
    delete_transformer(Ctx, Id, #{}).

-spec delete_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete transformer mapping
%% Delete an AI transformer mapping
-spec delete_transformer_mapping(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_mapping(Ctx, Id) ->
    delete_transformer_mapping(Ctx, Id, #{}).

-spec delete_transformer_mapping(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_mapping(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer/mappings/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete a transformer result
%% Delete a saved AI transformer result owned by your account.
-spec delete_transformer_result(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_result(Ctx, Id) ->
    delete_transformer_result(Ctx, Id, #{}).

-spec delete_transformer_result(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_result(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer/results/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete transformer results
%% Delete your account's saved AI results, optionally for one transformer.
-spec delete_transformer_results(ctx:ctx()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_results(Ctx) ->
    delete_transformer_results(Ctx, #{}).

-spec delete_transformer_results(ctx:ctx(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformer_results(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer/results"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['aiTransformId'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete all transformers
%% Delete all AI transformers and schemas
-spec delete_transformers(ctx:ctx()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformers(Ctx) ->
    delete_transformers(Ctx, #{}).

-spec delete_transformers(ctx:ctx(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_transformers(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/ai/transformer"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Export transformer results
%% Export AI transformer results in formats such as Excel, CSV, XML etc.
-spec export_transformer_results(ctx:ctx(), maislurp-client-erlang_export_transformer_options:maislurp-client-erlang_export_transformer_options()) -> {ok, maislurp-client-erlang_export_transformer_response:maislurp-client-erlang_export_transformer_response(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
export_transformer_results(Ctx, MaislurpClientErlangExportTransformerOptions) ->
    export_transformer_results(Ctx, MaislurpClientErlangExportTransformerOptions, #{}).

-spec export_transformer_results(ctx:ctx(), maislurp-client-erlang_export_transformer_options:maislurp-client-erlang_export_transformer_options(), maps:map()) -> {ok, maislurp-client-erlang_export_transformer_response:maislurp-client-erlang_export_transformer_response(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
export_transformer_results(Ctx, MaislurpClientErlangExportTransformerOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer/results/export"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangExportTransformerOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Extract schema-validated data from an existing email or SMS with verified source evidence
%% Extract schema-validated data from an existing email or SMS with verified source evidence. Missing or ambiguous data is not invented. Idempotency-Key enables 15-minute retry deduplication; reuse it only for an identical logical request.
-spec extract_ai_message(ctx:ctx(), maislurp-client-erlang_extract_ai_message_options:maislurp-client-erlang_extract_ai_message_options()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
extract_ai_message(Ctx, MaislurpClientErlangExtractAiMessageOptions) ->
    extract_ai_message(Ctx, MaislurpClientErlangExtractAiMessageOptions, #{}).

-spec extract_ai_message(ctx:ctx(), maislurp-client-erlang_extract_ai_message_options:maislurp-client-erlang_extract_ai_message_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
extract_ai_message(Ctx, MaislurpClientErlangExtractAiMessageOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/messages/extract"],
    QS = [],
    Headers = []++maislurp-client-erlang_utils:optional_params(['Idempotency-Key'], _OptionalParams),
    Body1 = MaislurpClientErlangExtractAiMessageOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Generate structured content for an attachment
%% Use output schemas to extract data from an attachment using AI
-spec generate_structured_content_from_attachment(ctx:ctx(), maislurp-client-erlang_generate_structured_content_attachment_options:maislurp-client-erlang_generate_structured_content_attachment_options()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_attachment(Ctx, MaislurpClientErlangGenerateStructuredContentAttachmentOptions) ->
    generate_structured_content_from_attachment(Ctx, MaislurpClientErlangGenerateStructuredContentAttachmentOptions, #{}).

-spec generate_structured_content_from_attachment(ctx:ctx(), maislurp-client-erlang_generate_structured_content_attachment_options:maislurp-client-erlang_generate_structured_content_attachment_options(), maps:map()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_attachment(Ctx, MaislurpClientErlangGenerateStructuredContentAttachmentOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/structured-content/attachment"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangGenerateStructuredContentAttachmentOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Generate structured content for an email
%% Use output schemas to extract data from an email using AI
-spec generate_structured_content_from_email(ctx:ctx(), maislurp-client-erlang_generate_structured_content_email_options:maislurp-client-erlang_generate_structured_content_email_options()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_email(Ctx, MaislurpClientErlangGenerateStructuredContentEmailOptions) ->
    generate_structured_content_from_email(Ctx, MaislurpClientErlangGenerateStructuredContentEmailOptions, #{}).

-spec generate_structured_content_from_email(ctx:ctx(), maislurp-client-erlang_generate_structured_content_email_options:maislurp-client-erlang_generate_structured_content_email_options(), maps:map()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_email(Ctx, MaislurpClientErlangGenerateStructuredContentEmailOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/structured-content/email"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangGenerateStructuredContentEmailOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Generate structured content for a TXT message
%% Use output schemas to extract data from an SMS using AI
-spec generate_structured_content_from_sms(ctx:ctx(), maislurp-client-erlang_generate_structured_content_sms_options:maislurp-client-erlang_generate_structured_content_sms_options()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_sms(Ctx, MaislurpClientErlangGenerateStructuredContentSmsOptions) ->
    generate_structured_content_from_sms(Ctx, MaislurpClientErlangGenerateStructuredContentSmsOptions, #{}).

-spec generate_structured_content_from_sms(ctx:ctx(), maislurp-client-erlang_generate_structured_content_sms_options:maislurp-client-erlang_generate_structured_content_sms_options(), maps:map()) -> {ok, maislurp-client-erlang_structured_content_result_dto:maislurp-client-erlang_structured_content_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
generate_structured_content_from_sms(Ctx, MaislurpClientErlangGenerateStructuredContentSmsOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/structured-content/sms"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangGenerateStructuredContentSmsOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List supported message-testing AI models
%% Discover enum model selectors, resolved provider models, evaluator versions and token multipliers. Pinned models never silently fall back.
-spec get_ai_message_models(ctx:ctx()) -> {ok, [maislurp-client-erlang_a_i_message_model_dto:maislurp-client-erlang_a_i_message_model_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_ai_message_models(Ctx) ->
    get_ai_message_models(Ctx, #{}).

-spec get_ai_message_models(ctx:ctx(), maps:map()) -> {ok, [maislurp-client-erlang_a_i_message_model_dto:maislurp-client-erlang_a_i_message_model_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_ai_message_models(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/models"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get export transformer results job
%% Get the job status for an export
-spec get_export_transformer_results_job(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_export_transformer_result_job_dto:maislurp-client-erlang_export_transformer_result_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_export_transformer_results_job(Ctx, Id) ->
    get_export_transformer_results_job(Ctx, Id, #{}).

-spec get_export_transformer_results_job(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_export_transformer_result_job_dto:maislurp-client-erlang_export_transformer_result_job_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_export_transformer_results_job(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer/results/export/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a transformer
%% Get AI transformer and schemas by ID
-spec get_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer(Ctx, Id) ->
    get_transformer(Ctx, Id, #{}).

-spec get_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get transformer mapping
%% Get an AI transformer mapping
-spec get_transformer_mapping(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_dto:maislurp-client-erlang_a_i_transform_mapping_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_mapping(Ctx, Id) ->
    get_transformer_mapping(Ctx, Id, #{}).

-spec get_transformer_mapping(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_dto:maislurp-client-erlang_a_i_transform_mapping_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_mapping(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/mappings/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get transformer mappings
%% Get AI transformer mappings to other entities
-spec get_transformer_mappings(ctx:ctx()) -> {ok, maislurp-client-erlang_page_ai_transform_mapping_projection:maislurp-client-erlang_page_ai_transform_mapping_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_mappings(Ctx) ->
    get_transformer_mappings(Ctx, #{}).

-spec get_transformer_mappings(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_ai_transform_mapping_projection:maislurp-client-erlang_page_ai_transform_mapping_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_mappings(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/mappings"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['aiTransformId', 'entityId', 'entityType', 'page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get transformer result
%% Get AI transformer result
-spec get_transformer_result(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_a_i_transform_result_dto:maislurp-client-erlang_a_i_transform_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_result(Ctx, Id) ->
    get_transformer_result(Ctx, Id, #{}).

-spec get_transformer_result(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_result_dto:maislurp-client-erlang_a_i_transform_result_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_result(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/results/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get transformer results
%% Get AI transformer results
-spec get_transformer_results(ctx:ctx()) -> {ok, maislurp-client-erlang_page_ai_transform_result_projection:maislurp-client-erlang_page_ai_transform_result_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_results(Ctx) ->
    get_transformer_results(Ctx, #{}).

-spec get_transformer_results(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_ai_transform_result_projection:maislurp-client-erlang_page_ai_transform_result_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_results(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/results"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['emailId', 'smsId', 'attachmentId', 'aiTransformId', 'aiTransformMappingId', 'entityId', 'entityType', 'page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get transformer results table
%% Get AI transformer results in table format
-spec get_transformer_results_table(ctx:ctx(), boolean(), boolean()) -> {ok, maislurp-client-erlang_page_table_data:maislurp-client-erlang_page_table_data(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_results_table(Ctx, IncludeMetaData, FlattenArraysToRows) ->
    get_transformer_results_table(Ctx, IncludeMetaData, FlattenArraysToRows, #{}).

-spec get_transformer_results_table(ctx:ctx(), boolean(), boolean(), maps:map()) -> {ok, maislurp-client-erlang_page_table_data:maislurp-client-erlang_page_table_data(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformer_results_table(Ctx, IncludeMetaData, FlattenArraysToRows, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer/results/table"],
    QS = lists:flatten([{<<"includeMetaData">>, IncludeMetaData}, {<<"flattenArraysToRows">>, FlattenArraysToRows}])++maislurp-client-erlang_utils:optional_params(['emailId', 'smsId', 'attachmentId', 'aiTransformId', 'aiTransformMappingId', 'entityId', 'entityType', 'page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List transformers
%% List all AI transforms
-spec get_transformers(ctx:ctx()) -> {ok, maislurp-client-erlang_page_ai_transform_projection:maislurp-client-erlang_page_ai_transform_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformers(Ctx) ->
    get_transformers(Ctx, #{}).

-spec get_transformers(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_ai_transform_projection:maislurp-client-erlang_page_ai_transform_projection(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_transformers(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/ai/transformer"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['page', 'size', 'sort', 'include'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Invoke a transformer
%% Execute an AI transformer to generate structured content
-spec invoke_transformer(ctx:ctx(), maislurp-client-erlang_invoke_transformer_options:maislurp-client-erlang_invoke_transformer_options()) -> {ok, maislurp-client-erlang_conditional_structured_content_result:maislurp-client-erlang_conditional_structured_content_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
invoke_transformer(Ctx, MaislurpClientErlangInvokeTransformerOptions) ->
    invoke_transformer(Ctx, MaislurpClientErlangInvokeTransformerOptions, #{}).

-spec invoke_transformer(ctx:ctx(), maislurp-client-erlang_invoke_transformer_options:maislurp-client-erlang_invoke_transformer_options(), maps:map()) -> {ok, maislurp-client-erlang_conditional_structured_content_result:maislurp-client-erlang_conditional_structured_content_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
invoke_transformer(Ctx, MaislurpClientErlangInvokeTransformerOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer/invoke"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangInvokeTransformerOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Test transformer mapping match result
%% Evaluate transform mapping match conditions for given email, sms, or attachment
-spec test_transformer_mapping_match(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_match_result:maislurp-client-erlang_a_i_transform_mapping_match_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
test_transformer_mapping_match(Ctx, Id) ->
    test_transformer_mapping_match(Ctx, Id, #{}).

-spec test_transformer_mapping_match(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_mapping_match_result:maislurp-client-erlang_a_i_transform_mapping_match_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
test_transformer_mapping_match(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/transformer/mappings/", Id, "/match"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['emailId', 'smsId', 'attachmentId'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Replace a saved transformer definition
%% Keep the transformer ID and input mappings. Future runs use the replacement definition. Omitted optional fields are cleared.
-spec update_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_ai_transform_create_options:maislurp-client-erlang_ai_transform_create_options()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_transformer(Ctx, Id, MaislurpClientErlangAiTransformCreateOptions) ->
    update_transformer(Ctx, Id, MaislurpClientErlangAiTransformCreateOptions, #{}).

-spec update_transformer(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_ai_transform_create_options:maislurp-client-erlang_ai_transform_create_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_transform_dto:maislurp-client-erlang_a_i_transform_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_transformer(Ctx, Id, MaislurpClientErlangAiTransformCreateOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/ai/transformer/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangAiTransformCreateOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Validate structured content schema
%% Check if a schema is valid and can be used to extract data using AI
-spec validate_structured_output_schema(ctx:ctx(), maislurp-client-erlang_structured_output_schema:maislurp-client-erlang_structured_output_schema()) -> {ok, maislurp-client-erlang_structured_output_schema_validation:maislurp-client-erlang_structured_output_schema_validation(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
validate_structured_output_schema(Ctx, MaislurpClientErlangStructuredOutputSchema) ->
    validate_structured_output_schema(Ctx, MaislurpClientErlangStructuredOutputSchema, #{}).

-spec validate_structured_output_schema(ctx:ctx(), maislurp-client-erlang_structured_output_schema:maislurp-client-erlang_structured_output_schema(), maps:map()) -> {ok, maislurp-client-erlang_structured_output_schema_validation:maislurp-client-erlang_structured_output_schema_validation(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
validate_structured_output_schema(Ctx, MaislurpClientErlangStructuredOutputSchema, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/structured-content/validate"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangStructuredOutputSchema,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Find a message across explicit inboxes or phones, then assert and extract from that same message
%% Find a message across explicit inboxes or phones, then assert and extract from that same message. Checks never select a replacement message after failure. Idempotency-Key enables 15-minute retry deduplication; reuse it only for an identical logical request.
-spec wait_for_ai_message(ctx:ctx(), maislurp-client-erlang_wait_for_ai_message_options:maislurp-client-erlang_wait_for_ai_message_options()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
wait_for_ai_message(Ctx, MaislurpClientErlangWaitForAiMessageOptions) ->
    wait_for_ai_message(Ctx, MaislurpClientErlangWaitForAiMessageOptions, #{}).

-spec wait_for_ai_message(ctx:ctx(), maislurp-client-erlang_wait_for_ai_message_options:maislurp-client-erlang_wait_for_ai_message_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_message_result:maislurp-client-erlang_a_i_message_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
wait_for_ai_message(Ctx, MaislurpClientErlangWaitForAiMessageOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/messages/wait"],
    QS = [],
    Headers = []++maislurp-client-erlang_utils:optional_params(['Idempotency-Key'], _OptionalParams),
    Body1 = MaislurpClientErlangWaitForAiMessageOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Wait for all named email and SMS expectations under one shared deadline and AI token budget
%% Wait for all named email and SMS expectations under one shared deadline and AI token budget. Idempotency-Key enables 15-minute retry deduplication; reuse it only for an identical logical request.
-spec wait_for_ai_messages(ctx:ctx(), maislurp-client-erlang_wait_for_ai_messages_options:maislurp-client-erlang_wait_for_ai_messages_options()) -> {ok, maislurp-client-erlang_a_i_messages_result:maislurp-client-erlang_a_i_messages_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
wait_for_ai_messages(Ctx, MaislurpClientErlangWaitForAiMessagesOptions) ->
    wait_for_ai_messages(Ctx, MaislurpClientErlangWaitForAiMessagesOptions, #{}).

-spec wait_for_ai_messages(ctx:ctx(), maislurp-client-erlang_wait_for_ai_messages_options:maislurp-client-erlang_wait_for_ai_messages_options(), maps:map()) -> {ok, maislurp-client-erlang_a_i_messages_result:maislurp-client-erlang_a_i_messages_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
wait_for_ai_messages(Ctx, MaislurpClientErlangWaitForAiMessagesOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/ai/messages/wait-all"],
    QS = [],
    Headers = []++maislurp-client-erlang_utils:optional_params(['Idempotency-Key'], _OptionalParams),
    Body1 = MaislurpClientErlangWaitForAiMessagesOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).


