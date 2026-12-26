-module(maislurp-client-erlang_email_tracking_controller_api).

-export([create_tracked_emails/2, create_tracked_emails/3,
         delete_tracked_email/2, delete_tracked_email/3,
         get_tracked_email/2, get_tracked_email/3,
         get_tracked_email_events/2, get_tracked_email_events/3,
         get_tracked_emails/1, get_tracked_emails/2,
         get_tracking_batch/2, get_tracking_batch/3,
         get_tracking_client_report/2, get_tracking_client_report/3,
         get_tracking_events/1, get_tracking_events/2,
         get_tracking_recipients/1, get_tracking_recipients/2,
         get_tracking_summary/1, get_tracking_summary/2,
         get_tracking_usage/1, get_tracking_usage/2,
         set_tracking_spend_cap/2, set_tracking_spend_cap/3,
         update_tracked_email/3, update_tracked_email/4]).

-define(BASE_URL, "").

%% @doc Create tracked emails
%% Instrument email HTML for open and click tracking for each recipient. Returns the HTML to send, or a template and tokens, or tracking URLs only. MailSlurp does not send the email.
-spec create_tracked_emails(ctx:ctx(), maislurp-client-erlang_create_tracked_emails_options:maislurp-client-erlang_create_tracked_emails_options()) -> {ok, maislurp-client-erlang_create_tracked_emails_result:maislurp-client-erlang_create_tracked_emails_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_tracked_emails(Ctx, MaislurpClientErlangCreateTrackedEmailsOptions) ->
    create_tracked_emails(Ctx, MaislurpClientErlangCreateTrackedEmailsOptions, #{}).

-spec create_tracked_emails(ctx:ctx(), maislurp-client-erlang_create_tracked_emails_options:maislurp-client-erlang_create_tracked_emails_options(), maps:map()) -> {ok, maislurp-client-erlang_create_tracked_emails_result:maislurp-client-erlang_create_tracked_emails_result(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
create_tracked_emails(Ctx, MaislurpClientErlangCreateTrackedEmailsOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = post,
    Path = ["/email-tracking/emails"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangCreateTrackedEmailsOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Delete a tracked email
%% Erase a tracked email and its events. Links in emails already delivered keep redirecting. Usage is not refunded.
-spec delete_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_tracked_email(Ctx, Id) ->
    delete_tracked_email(Ctx, Id, #{}).

-spec delete_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
delete_tracked_email(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = delete,
    Path = ["/email-tracking/emails/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a tracked email
%% 
-spec get_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_tracked_email_dto:maislurp-client-erlang_tracked_email_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_email(Ctx, Id) ->
    get_tracked_email(Ctx, Id, #{}).

-spec get_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_tracked_email_dto:maislurp-client-erlang_tracked_email_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_email(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/emails/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List a tracked email's events
%% Opens and clicks for one tracked email, newest first, with how each was classified.
-spec get_tracked_email_events(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, [maislurp-client-erlang_tracking_event_dto:maislurp-client-erlang_tracking_event_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_email_events(Ctx, Id) ->
    get_tracked_email_events(Ctx, Id, #{}).

-spec get_tracked_email_events(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, [maislurp-client-erlang_tracking_event_dto:maislurp-client-erlang_tracking_event_dto()], maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_email_events(Ctx, Id, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/emails/", Id, "/events"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['limit'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List tracked emails
%% 
-spec get_tracked_emails(ctx:ctx()) -> {ok, maislurp-client-erlang_page_tracked_email:maislurp-client-erlang_page_tracked_email(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_emails(Ctx) ->
    get_tracked_emails(Ctx, #{}).

-spec get_tracked_emails(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_tracked_email:maislurp-client-erlang_page_tracked_email(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracked_emails(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/emails"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['campaign', 'tag', 'recipient', 'externalId', 'batchId', 'inboxId', 'state', 'since', 'before', 'page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a tracking batch
%% The links, template and engagement counts of one create call.
-spec get_tracking_batch(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()) -> {ok, maislurp-client-erlang_tracking_batch_dto:maislurp-client-erlang_tracking_batch_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_batch(Ctx, BatchId) ->
    get_tracking_batch(Ctx, BatchId, #{}).

-spec get_tracking_batch(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maps:map()) -> {ok, maislurp-client-erlang_tracking_batch_dto:maislurp-client-erlang_tracking_batch_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_batch(Ctx, BatchId, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/batches/", BatchId, ""],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get a campaign client report
%% Count image fetch and click device signals on up to 5,000 tracked messages created in a campaign. Counts are per message and can overlap. Defaults to the last 30 days. Image proxy signals leave the device unknown.
-spec get_tracking_client_report(ctx:ctx(), binary()) -> {ok, maislurp-client-erlang_tracking_client_report_dto:maislurp-client-erlang_tracking_client_report_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_client_report(Ctx, Campaign) ->
    get_tracking_client_report(Ctx, Campaign, #{}).

-spec get_tracking_client_report(ctx:ctx(), binary(), maps:map()) -> {ok, maislurp-client-erlang_tracking_client_report_dto:maislurp-client-erlang_tracking_client_report_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_client_report(Ctx, Campaign, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/client-report"],
    QS = lists:flatten([{<<"campaign">>, Campaign}])++maislurp-client-erlang_utils:optional_params(['since', 'before'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List tracking events for the account
%% Opens and clicks across all tracked emails in time order. Persist nextCursor and pass it back to read only new events; the polling alternative to webhooks.
-spec get_tracking_events(ctx:ctx()) -> {ok, maislurp-client-erlang_tracking_event_feed_dto:maislurp-client-erlang_tracking_event_feed_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_events(Ctx) ->
    get_tracking_events(Ctx, #{}).

-spec get_tracking_events(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_tracking_event_feed_dto:maislurp-client-erlang_tracking_event_feed_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_events(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/events"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['cursor', 'since', 'limit', 'type', 'humanOnly'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc List recipients by engagement
%% Recipients who reached at least `state` and have not reached `notState`. For example state=CLICKED&notState=REPLIED lists people to follow up with.
-spec get_tracking_recipients(ctx:ctx()) -> {ok, maislurp-client-erlang_page_tracked_email:maislurp-client-erlang_page_tracked_email(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_recipients(Ctx) ->
    get_tracking_recipients(Ctx, #{}).

-spec get_tracking_recipients(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_page_tracked_email:maislurp-client-erlang_page_tracked_email(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_recipients(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/recipients"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['state', 'notState', 'campaign', 'tag', 'batchId', 'since', 'before', 'page', 'size', 'sort'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Summarize tracking engagement
%% Tracked, opened, clicked and replied counts and rates, grouped by campaign, tag, batch or day.
-spec get_tracking_summary(ctx:ctx()) -> {ok, maislurp-client-erlang_tracking_summary_dto:maislurp-client-erlang_tracking_summary_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_summary(Ctx) ->
    get_tracking_summary(Ctx, #{}).

-spec get_tracking_summary(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_tracking_summary_dto:maislurp-client-erlang_tracking_summary_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_summary(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/summary"],
    QS = lists:flatten([])++maislurp-client-erlang_utils:optional_params(['groupBy', 'campaign', 'tag', 'batchId', 'since', 'before'], _OptionalParams),
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Get tracked email usage
%% Tracked emails included in this billing period, how many are used and how many remain. Call it before a large batch.
-spec get_tracking_usage(ctx:ctx()) -> {ok, maislurp-client-erlang_email_tracking_usage_dto:maislurp-client-erlang_email_tracking_usage_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_usage(Ctx) ->
    get_tracking_usage(Ctx, #{}).

-spec get_tracking_usage(ctx:ctx(), maps:map()) -> {ok, maislurp-client-erlang_email_tracking_usage_dto:maislurp-client-erlang_email_tracking_usage_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
get_tracking_usage(Ctx, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = get,
    Path = ["/email-tracking/usage"],
    QS = [],
    Headers = [],
    Body1 = [],
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Set the tracking spend cap
%% Set or clear the account's monthly maximum number of tracked emails, including the allowance. A call that would pass it is refused with W_426_TRACKING_SPEND_CAP_REACHED. Needs an account admin or the MANAGE_BILLING permission.
-spec set_tracking_spend_cap(ctx:ctx(), maislurp-client-erlang_set_tracking_spend_cap_options:maislurp-client-erlang_set_tracking_spend_cap_options()) -> {ok, maislurp-client-erlang_email_tracking_usage_dto:maislurp-client-erlang_email_tracking_usage_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_tracking_spend_cap(Ctx, MaislurpClientErlangSetTrackingSpendCapOptions) ->
    set_tracking_spend_cap(Ctx, MaislurpClientErlangSetTrackingSpendCapOptions, #{}).

-spec set_tracking_spend_cap(ctx:ctx(), maislurp-client-erlang_set_tracking_spend_cap_options:maislurp-client-erlang_set_tracking_spend_cap_options(), maps:map()) -> {ok, maislurp-client-erlang_email_tracking_usage_dto:maislurp-client-erlang_email_tracking_usage_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
set_tracking_spend_cap(Ctx, MaislurpClientErlangSetTrackingSpendCapOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = put,
    Path = ["/email-tracking/usage/cap"],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangSetTrackingSpendCapOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).

%% @doc Update a tracked email
%% Change tags, metadata or campaign, or stop recording events. Links keep redirecting.
-spec update_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_tracked_email_options:maislurp-client-erlang_update_tracked_email_options()) -> {ok, maislurp-client-erlang_tracked_email_dto:maislurp-client-erlang_tracked_email_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_tracked_email(Ctx, Id, MaislurpClientErlangUpdateTrackedEmailOptions) ->
    update_tracked_email(Ctx, Id, MaislurpClientErlangUpdateTrackedEmailOptions, #{}).

-spec update_tracked_email(ctx:ctx(), maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(), maislurp-client-erlang_update_tracked_email_options:maislurp-client-erlang_update_tracked_email_options(), maps:map()) -> {ok, maislurp-client-erlang_tracked_email_dto:maislurp-client-erlang_tracked_email_dto(), maislurp-client-erlang_utils:response_info()} | {ok, hackney:client_ref()} | {error, term(), maislurp-client-erlang_utils:response_info()}.
update_tracked_email(Ctx, Id, MaislurpClientErlangUpdateTrackedEmailOptions, Optional) ->
    _OptionalParams = maps:get(params, Optional, #{}),
    Cfg = maps:get(cfg, Optional, application:get_env(kuberl, config, #{})),

    Method = patch,
    Path = ["/email-tracking/emails/", Id, ""],
    QS = [],
    Headers = [],
    Body1 = MaislurpClientErlangUpdateTrackedEmailOptions,
    ContentTypeHeader = maislurp-client-erlang_utils:select_header_content_type([<<"application/json">>]),
    Opts = maps:get(hackney_opts, Optional, []),

    maislurp-client-erlang_utils:request(Ctx, Method, [?BASE_URL, Path], QS, ContentTypeHeader++Headers, Body1, Opts, Cfg).


