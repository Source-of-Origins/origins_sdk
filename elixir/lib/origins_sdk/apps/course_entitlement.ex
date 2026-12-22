defmodule OriginsSdk.Apps.CourseEntitlement do
  @moduledoc """
  Mirror of `Origins.Apps.CourseEntitlement` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    app_id: String.t() | nil,
    ended_at: DateTime.t() | nil,
    ends_at: DateTime.t() | nil,
    granted_at: DateTime.t(),
    granted_by_email: String.t() | nil,
    granted_by_key_name: String.t() | nil,
    granted_by_name: String.t() | nil,
    id: String.t(),
    plan: OriginsSdk.Apps.Plan.t() | nil,
    plan_id: String.t() | nil,
    reason: String.t() | nil,
    scope: any(),
    source: any(),
    tier: String.t(),
    user: OriginsSdk.Accounts.User.t() | nil,
    user_id: String.t()
    }

  defstruct [
    :app_id,
    :ended_at,
    :ends_at,
    :granted_at,
    :granted_by_email,
    :granted_by_key_name,
    :granted_by_name,
    :id,
    :plan,
    :plan_id,
    :reason,
    :scope,
    :source,
    :tier,
    :user,
    :user_id
  ]

  @primitive_fields ~w(app_id ended_at ends_at granted_at granted_by_email granted_by_key_name granted_by_name id plan_id reason scope source tier user_id)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:app_id, :ended_at, :ends_at, :granted_at, :granted_by_email, :granted_by_key_name, :granted_by_name, :id, :plan_id, :reason, :scope, :source, :tier, :user_id]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      app_id: map["app_id"],
      ended_at: OriginsSdk.Internal.decode_datetime(map["ended_at"]),
      ends_at: OriginsSdk.Internal.decode_datetime(map["ends_at"]),
      granted_at: OriginsSdk.Internal.decode_datetime(map["granted_at"]),
      granted_by_email: map["granted_by_email"],
      granted_by_key_name: map["granted_by_key_name"],
      granted_by_name: map["granted_by_name"],
      id: map["id"],
      plan: OriginsSdk.Apps.Plan.from_json(map["plan"]),
      plan_id: map["plan_id"],
      reason: map["reason"],
      scope: map["scope"],
      source: map["source"],
      tier: map["tier"],
      user: OriginsSdk.Accounts.User.from_json(map["user"]),
      user_id: map["user_id"]
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
