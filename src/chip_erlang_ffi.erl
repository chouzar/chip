-module(chip_erlang_ffi).
-export([decode_down_message/1, put_named_registry/2, get_named_registry/1]).

decode_down_message(Message) ->
    % Exit reasons: https://elixirforum.com/t/why-does-registry-use-set-and-duplicate-bag/44058
    case Message of
        {'DOWN', Monitor, process, Pid, _ExitReason} when is_reference(Monitor) and is_pid(Pid) ->
            {ok, {process_down, Monitor, Pid}};

        _other ->
            {error, nil}
        end.

put_named_registry(Name, Registry) ->
    persistent_term:put({chip_registry, Name}, Registry),
    nil.

get_named_registry(Name) ->
    case persistent_term:get({chip_registry, Name}, undefined) of
        undefined ->
            {error, nil};

        Registry ->
            {ok, Registry}
    end.
