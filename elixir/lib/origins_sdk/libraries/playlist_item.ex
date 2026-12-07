defmodule OriginsSdk.Libraries.PlaylistItem do
  @moduledoc """
  Mirror of `Origins.Libraries.PlaylistItem` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    created_at: DateTime.t(),
    id: String.t(),
    item_type: any(),
    library: OriginsSdk.Libraries.Library.t() | nil,
    library_file: OriginsSdk.Libraries.LibraryFile.t() | nil,
    library_file_id: String.t() | nil,
    library_id: String.t() | nil,
    playlist: OriginsSdk.Libraries.Playlist.t() | nil,
    playlist_id: String.t(),
    position: Decimal.t(),
    updated_at: DateTime.t()
    }

  defstruct [
    :created_at,
    :id,
    :item_type,
    :library,
    :library_file,
    :library_file_id,
    :library_id,
    :playlist,
    :playlist_id,
    :position,
    :updated_at
  ]

  @primitive_fields ~w(created_at id item_type library_file_id library_id playlist_id position updated_at)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:created_at, :id, :item_type, :library_file_id, :library_id, :playlist_id, :position, :updated_at]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      id: map["id"],
      item_type: map["item_type"],
      library: OriginsSdk.Libraries.Library.from_json(map["library"]),
      library_file: OriginsSdk.Libraries.LibraryFile.from_json(map["library_file"]),
      library_file_id: map["library_file_id"],
      library_id: map["library_id"],
      playlist: OriginsSdk.Libraries.Playlist.from_json(map["playlist"]),
      playlist_id: map["playlist_id"],
      position: map["position"],
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"])
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
