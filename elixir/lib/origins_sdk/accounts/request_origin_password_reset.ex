defmodule OriginsSdk.Accounts.RequestOriginPasswordReset do
  @moduledoc """
  Input + metadata types for `request_origin_password_reset`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `request_origin_password_reset`."

    @type t :: %__MODULE__{
          email: String.t(),
          origin_entity_id: String.t()
        }

    @enforce_keys [:email, :origin_entity_id]
    defstruct [:email, :origin_entity_id]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"email" => input.email, "origin_entity_id" => input.origin_entity_id}
    end
  end


end
