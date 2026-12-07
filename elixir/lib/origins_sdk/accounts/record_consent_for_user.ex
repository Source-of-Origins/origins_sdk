defmodule OriginsSdk.Accounts.RecordConsentForUser do
  @moduledoc """
  Input + metadata types for `record_consent_for_user`. Generated — do not edit by hand.
  """

  defmodule Input do
    @moduledoc "Required arguments for `record_consent_for_user`."

    @type t :: %__MODULE__{
          custom_name: String.t() | nil,
          granted: boolean(),
          ip: String.t() | nil,
          kind: any(),
          method: any(),
          policy_version: String.t(),
          text_shown: String.t(),
          user_agent: String.t() | nil,
          user_id: String.t()
        }

    @enforce_keys [:granted, :kind, :method, :policy_version, :text_shown, :user_id]
    defstruct [:custom_name, :granted, :ip, :kind, :method, :policy_version, :text_shown, :user_agent, :user_id]

    @doc false
    def to_json(%__MODULE__{} = input) do
      %{"custom_name" => input.custom_name, "granted" => input.granted, "ip" => input.ip, "kind" => input.kind, "method" => input.method, "policy_version" => input.policy_version, "text_shown" => input.text_shown, "user_agent" => input.user_agent, "user_id" => input.user_id}
    end
  end


end
