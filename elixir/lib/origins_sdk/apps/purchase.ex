defmodule OriginsSdk.Apps.Purchase do
  @moduledoc """
  Mirror of `Origins.Apps.Purchase` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    amount_cents: integer(),
    created_at: DateTime.t(),
    currency: String.t(),
    fulfilled_at: DateTime.t() | nil,
    id: String.t(),
    plan_id: String.t(),
    user_id: String.t()
    }

  defstruct [
    :amount_cents,
    :created_at,
    :currency,
    :fulfilled_at,
    :id,
    :plan_id,
    :user_id
  ]

  @primitive_fields ~w(amount_cents created_at currency fulfilled_at id plan_id user_id)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:amount_cents, :created_at, :currency, :fulfilled_at, :id, :plan_id, :user_id]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      amount_cents: map["amount_cents"],
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      currency: map["currency"],
      fulfilled_at: OriginsSdk.Internal.decode_datetime(map["fulfilled_at"]),
      id: map["id"],
      plan_id: map["plan_id"],
      user_id: map["user_id"]
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
