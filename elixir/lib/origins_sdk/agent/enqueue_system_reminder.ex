defmodule OriginsSdk.Agent.EnqueueSystemReminder do
  @moduledoc """
  Input + metadata types for `enqueue_system_reminder`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `enqueue_system_reminder`."

    @type t :: %__MODULE__{
          kind: String.t(),
          origin_entity_id: String.t(),
          text: String.t(),
          user_id: String.t(),
          wake: boolean()
        }

    @enforce_keys [:kind, :origin_entity_id, :text, :user_id, :wake]
    defstruct [:kind, :origin_entity_id, :text, :user_id, :wake]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"kind" => input.kind, "origin_entity_id" => input.origin_entity_id, "text" => input.text, "user_id" => input.user_id, "wake" => input.wake}
    end
  end


end
