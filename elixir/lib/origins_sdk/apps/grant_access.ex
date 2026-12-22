defmodule OriginsSdk.Apps.GrantAccess do
  @moduledoc """
  Input + metadata types for `grant_access`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `grant_access`."

    @type t :: %__MODULE__{
          ends_at: DateTime.t() | nil,
          plan_id: String.t(),
          reason: String.t() | nil,
          user_id: String.t()
        }

    @enforce_keys [:plan_id, :user_id]
    defstruct [:ends_at, :plan_id, :reason, :user_id]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"ends_at" => input.ends_at, "plan_id" => input.plan_id, "reason" => input.reason, "user_id" => input.user_id}
    end
  end


end
