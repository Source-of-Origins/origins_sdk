defmodule OriginsSdk.Identity.AcceptMembershipInvitation do
  @moduledoc """
  Input + metadata types for `accept_membership_invitation`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `accept_membership_invitation`."

    @type t :: %__MODULE__{
          invitation_token: String.t()
        }

    @enforce_keys [:invitation_token]
    defstruct [:invitation_token]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"invitation_token" => input.invitation_token}
    end
  end


end
