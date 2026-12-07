defmodule OriginsSdk.Accounts.CreateAnonymousUser do
  @moduledoc """
  Input + metadata types for `create_anonymous_user`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `create_anonymous_user`."

    @type t :: %__MODULE__{
          display_name: String.t() | nil,
          email: String.t()
        }

    @enforce_keys [:email]
    defstruct [:display_name, :email]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"display_name" => input.display_name, "email" => input.email}
    end
  end


end
