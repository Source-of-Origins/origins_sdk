defmodule OriginsSdk.Apps.RemoveAccess do
  @moduledoc """
  Input + metadata types for `remove_access`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `remove_access`."

    @type t :: %__MODULE__{

        }

    @enforce_keys []
    defstruct []

    @doc false
    def to_json(%__MODULE__{} = _input) do
      %{}
    end
  end


end
