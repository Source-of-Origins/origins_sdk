defmodule OriginsSdk.Messaging.ChatBinding do
  @moduledoc """
  Mirror of `Origins.Messaging.ChatBinding` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    bound_at: DateTime.t() | nil,
    chat_guid: String.t() | nil,
    created_at: DateTime.t(),
    id: String.t(),
    notes: String.t() | nil,
    origin_entity: OriginsSdk.Identity.OriginEntity.t() | nil,
    origin_entity_id: String.t(),
    prospect_labels: map(),
    prospect_phones: list(),
    updated_at: DateTime.t()
    }

  defstruct [
    :bound_at,
    :chat_guid,
    :created_at,
    :id,
    :notes,
    :origin_entity,
    :origin_entity_id,
    :prospect_labels,
    :prospect_phones,
    :updated_at
  ]

  @primitive_fields ~w(bound_at chat_guid created_at id notes origin_entity_id prospect_labels updated_at)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:bound_at, :chat_guid, :created_at, :id, :notes, :origin_entity_id, :prospect_labels, :updated_at, :prospect_phones]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      bound_at: OriginsSdk.Internal.decode_datetime(map["bound_at"]),
      chat_guid: map["chat_guid"],
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      id: map["id"],
      notes: map["notes"],
      origin_entity: OriginsSdk.Identity.OriginEntity.from_json(map["origin_entity"]),
      origin_entity_id: map["origin_entity_id"],
      prospect_labels: map["prospect_labels"],
      prospect_phones: map["prospect_phones"],
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"])
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
