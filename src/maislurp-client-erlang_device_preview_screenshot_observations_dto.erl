-module(maislurp-client-erlang_device_preview_screenshot_observations_dto).

-export([encode/1]).

-export_type([maislurp-client-erlang_device_preview_screenshot_observations_dto/0]).

-type maislurp-client-erlang_device_preview_screenshot_observations_dto() ::
    #{ 'surface' => binary(),
       'identityVerified' => boolean(),
       'identityMatchedBy' => binary(),
       'capturedBeforeOpen' => boolean(),
       'otherRowsMasked' => boolean(),
       'targetRow' => maislurp-client-erlang_device_preview_rect_dto:maislurp-client-erlang_device_preview_rect_dto(),
       'rowText' => binary(),
       'textSource' => binary(),
       'subjectVisibleCharacters' => integer(),
       'previewVisibleCharacters' => integer()
     }.

encode(#{ 'surface' := Surface,
          'identityVerified' := IdentityVerified,
          'identityMatchedBy' := IdentityMatchedBy,
          'capturedBeforeOpen' := CapturedBeforeOpen,
          'otherRowsMasked' := OtherRowsMasked,
          'targetRow' := TargetRow,
          'rowText' := RowText,
          'textSource' := TextSource,
          'subjectVisibleCharacters' := SubjectVisibleCharacters,
          'previewVisibleCharacters' := PreviewVisibleCharacters
        }) ->
    #{ 'surface' => Surface,
       'identityVerified' => IdentityVerified,
       'identityMatchedBy' => IdentityMatchedBy,
       'capturedBeforeOpen' => CapturedBeforeOpen,
       'otherRowsMasked' => OtherRowsMasked,
       'targetRow' => TargetRow,
       'rowText' => RowText,
       'textSource' => TextSource,
       'subjectVisibleCharacters' => SubjectVisibleCharacters,
       'previewVisibleCharacters' => PreviewVisibleCharacters
     }.
