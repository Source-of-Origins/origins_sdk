defmodule OriginsSdk.Agent.Conversation do
  @moduledoc """
  Mirror of `Origins.Agent.Conversation` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    channel: String.t() | nil,
    closed_at: DateTime.t() | nil,
    created_at: DateTime.t(),
    has_agent_state: boolean() | nil,
    id: String.t(),
    is_root: boolean() | nil,
    last_message_at: DateTime.t(),
    memories: [OriginsSdk.AgentClient.Block.t()] | nil,
    message_count: integer(),
    metadata: map() | nil,
    origin_entity: OriginsSdk.Identity.OriginEntity.t() | nil,
    origin_entity_id: String.t(),
    phone_number: String.t() | nil,
    root_conversation: OriginsSdk.Agent.Conversation.t() | nil,
    root_conversation_id: String.t() | nil,
    sms_opt_in: boolean() | nil,
    started_at: DateTime.t(),
    status: String.t() | nil,
    threads: [OriginsSdk.Agent.Conversation.t()] | nil,
    updated_at: DateTime.t(),
    user: OriginsSdk.Accounts.User.t() | nil,
    user_email: String.t() | nil,
    user_id: String.t() | nil,
    user_name: String.t() | nil
    }

  defstruct [
    :channel,
    :closed_at,
    :created_at,
    :has_agent_state,
    :id,
    :is_root,
    :last_message_at,
    :memories,
    :message_count,
    :metadata,
    :origin_entity,
    :origin_entity_id,
    :phone_number,
    :root_conversation,
    :root_conversation_id,
    :sms_opt_in,
    :started_at,
    :status,
    :threads,
    :updated_at,
    :user,
    :user_email,
    :user_id,
    :user_name
  ]

  @primitive_fields ~w(channel closed_at created_at has_agent_state id is_root last_message_at message_count metadata origin_entity_id phone_number root_conversation_id sms_opt_in started_at status updated_at user_email user_id user_name)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:channel, :closed_at, :created_at, :has_agent_state, :id, :is_root, :last_message_at, :message_count, :metadata, :origin_entity_id, :phone_number, :root_conversation_id, :sms_opt_in, :started_at, :status, :updated_at, :user_email, :user_id, :user_name]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      channel: map["channel"],
      closed_at: OriginsSdk.Internal.decode_datetime(map["closed_at"]),
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      has_agent_state: map["has_agent_state"],
      id: map["id"],
      is_root: map["is_root"],
      last_message_at: OriginsSdk.Internal.decode_datetime(map["last_message_at"]),
      memories: OriginsSdk.AgentClient.Block.from_list(map["memories"]),
      message_count: map["message_count"],
      metadata: map["metadata"],
      origin_entity: OriginsSdk.Identity.OriginEntity.from_json(map["origin_entity"]),
      origin_entity_id: map["origin_entity_id"],
      phone_number: map["phone_number"],
      root_conversation: OriginsSdk.Agent.Conversation.from_json(map["root_conversation"]),
      root_conversation_id: map["root_conversation_id"],
      sms_opt_in: map["sms_opt_in"],
      started_at: OriginsSdk.Internal.decode_datetime(map["started_at"]),
      status: map["status"],
      threads: OriginsSdk.Agent.Conversation.from_list(map["threads"]),
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"]),
      user: OriginsSdk.Accounts.User.from_json(map["user"]),
      user_email: map["user_email"],
      user_id: map["user_id"],
      user_name: map["user_name"]
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
