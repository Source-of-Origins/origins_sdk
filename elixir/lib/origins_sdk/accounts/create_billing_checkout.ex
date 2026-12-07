defmodule OriginsSdk.Accounts.CreateBillingCheckout do
  @moduledoc """
  Input + metadata types for `create_billing_checkout`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `create_billing_checkout`."

    @type t :: %__MODULE__{
          plan: any(),
          return_path: String.t()
        }

    @enforce_keys [:plan, :return_path]
    defstruct [:plan, :return_path]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"plan" => input.plan, "return_path" => input.return_path}
    end
  end


end
