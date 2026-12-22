defmodule OriginsSdk.Identity.UpdateOriginEntityMembership do
  @moduledoc """
  Input + metadata types for `update_origin_entity_membership`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `update_origin_entity_membership`."

    @type t :: %__MODULE__{
          role: any()
        }

    @enforce_keys [:role]
    defstruct [:role]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"role" => input.role}
    end
  end


end
