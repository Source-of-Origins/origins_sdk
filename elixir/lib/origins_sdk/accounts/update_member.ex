defmodule OriginsSdk.Accounts.UpdateMember do
  @moduledoc """
  Input + metadata types for `update_member`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `update_member`."

    @type t :: %__MODULE__{
          email: String.t(),
          name: String.t() | nil
        }

    @enforce_keys [:email]
    defstruct [:email, :name]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"email" => input.email, "name" => input.name}
    end
  end


end
