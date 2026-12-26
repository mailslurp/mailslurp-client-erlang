-module(maislurp-client-erlang_ai_messages_result).

-export([encode/1]).

-export_type([maislurp-client-erlang_ai_messages_result/0]).

-type maislurp-client-erlang_ai_messages_result() ::
    #{ 'evaluationId' := maislurp-client-erlang_u_uid:maislurp-client-erlang_u_uid(),
       'status' := binary(),
       'results' := list(),
       'usage' := maislurp-client-erlang_a_i_message_usage:maislurp-client-erlang_a_i_message_usage(),
       'elapsedMs' := integer(),
       'summary' := binary(),
       'unsatisfiedExpectationIds' := list(),
       'successful' := boolean()
     }.

encode(#{ 'evaluationId' := EvaluationId,
          'status' := Status,
          'results' := Results,
          'usage' := Usage,
          'elapsedMs' := ElapsedMs,
          'summary' := Summary,
          'unsatisfiedExpectationIds' := UnsatisfiedExpectationIds,
          'successful' := Successful
        }) ->
    #{ 'evaluationId' => EvaluationId,
       'status' => Status,
       'results' => Results,
       'usage' => Usage,
       'elapsedMs' => ElapsedMs,
       'summary' => Summary,
       'unsatisfiedExpectationIds' => UnsatisfiedExpectationIds,
       'successful' => Successful
     }.
