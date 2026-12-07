defmodule OriginsSdk.Libraries.LibraryAccessGrant do
  @moduledoc """
  Mirror of `Origins.Libraries.LibraryAccessGrant` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    created_at: DateTime.t(),
    grantee_origin_entity: OriginsSdk.Identity.OriginEntity.t() | nil,
    grantee_origin_entity_id: String.t(),
    id: String.t(),
    library: OriginsSdk.Libraries.Library.t() | nil,
    library_id: String.t(),
    updated_at: DateTime.t()
    }

  defstruct [
    :created_at,
    :grantee_origin_entity,
    :grantee_origin_entity_id,
    :id,
    :library,
    :library_id,
    :updated_at
  ]

  @primitive_fields ~w(created_at grantee_origin_entity_id id library_id updated_at)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:created_at, :grantee_origin_entity_id, :id, :library_id, :updated_at]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      grantee_origin_entity: OriginsSdk.Identity.OriginEntity.from_json(map["grantee_origin_entity"]),
      grantee_origin_entity_id: map["grantee_origin_entity_id"],
      id: map["id"],
      library: OriginsSdk.Libraries.Library.from_json(map["library"]),
      library_id: map["library_id"],
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"])
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
