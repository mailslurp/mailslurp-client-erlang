-module(maislurp-client-erlang_device_preview_target_capture_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_target_capture_dto/0]).

-type maislurp-client-erlang_device_preview_target_capture_dto() ::
    #{ 'variant' := binary(),
       'status' := binary(),
       'failureCode' => binary(),
       'screenshotId' => maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid()
     }.

encode(#{ 'variant' := Variant,
          'status' := Status,
          'failureCode' := FailureCode,
          'screenshotId' := ScreenshotId
        }) ->
    #{ 'variant' => Variant,
       'status' => Status,
       'failureCode' => FailureCode,
       'screenshotId' => ScreenshotId
     }.
