defmodule OriginsSdk.Apps.App do
  @moduledoc """
  Mirror of `Origins.Apps.App` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    agent_public: map() | nil,
    assessment_graph: OriginsSdk.Apps.AssessmentGraph.t() | nil,
    authoring_document: OriginsSdk.Apps.AuthoringDocument.t() | nil,
    content_size: integer() | nil,
    courses: [OriginsSdk.Apps.App.t()] | nil,
    cover_image_url: String.t() | nil,
    created_at: DateTime.t(),
    enrollments: [OriginsSdk.Apps.CourseEnrollment.t()] | nil,
    example_briefing: OriginsSdk.Apps.DailyBriefingResult.t() | nil,
    generation_error: String.t() | nil,
    generation_format: String.t() | nil,
    generation_prompt: String.t() | nil,
    generation_status: String.t() | nil,
    has_agent_state: boolean() | nil,
    id: String.t(),
    is_published: boolean() | nil,
    markdoc_content: String.t(),
    meta: map() | nil,
    origin_entity: OriginsSdk.Identity.OriginEntity.t() | nil,
    origin_entity_id: String.t(),
    page_type: String.t(),
    programs: [OriginsSdk.Apps.App.t()] | nil,
    routed_course: OriginsSdk.Apps.App.t() | nil,
    slug: String.t(),
    source: String.t(),
    source_libraries: list() | nil,
    title: String.t() | nil,
    unlocked: boolean() | nil,
    updated_at: DateTime.t()
    }

  defstruct [
    :agent_public,
    :assessment_graph,
    :authoring_document,
    :content_size,
    :courses,
    :cover_image_url,
    :created_at,
    :enrollments,
    :example_briefing,
    :generation_error,
    :generation_format,
    :generation_prompt,
    :generation_status,
    :has_agent_state,
    :id,
    :is_published,
    :markdoc_content,
    :meta,
    :origin_entity,
    :origin_entity_id,
    :page_type,
    :programs,
    :routed_course,
    :slug,
    :source,
    :source_libraries,
    :title,
    :unlocked,
    :updated_at
  ]

  @primitive_fields ~w(content_size cover_image_url created_at generation_error generation_format generation_prompt generation_status has_agent_state id is_published markdoc_content meta origin_entity_id page_type slug source title unlocked updated_at)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [{:agent_public, [:name, :starters, :welcome_message]}, :content_size, :cover_image_url, :created_at, :generation_error, :generation_format, :generation_prompt, :generation_status, :has_agent_state, :id, :is_published, :markdoc_content, :meta, :origin_entity_id, :page_type, :slug, :source, :title, :unlocked, :updated_at, {:assessment_graph, [{:edges, [:condition_field, :condition_op, :condition_type, :condition_value, :source, :target]}, {:nodes, [:description, :highlight, :id, :kind, :loading_bars, :max, :min, {:options, [:label, :route, :segment, :value]}, :required, {:sliders, [:high_label, :id, :label, :low_label, :max, :min]}, :subtitle, :summary_items, :title, :type, :weight]}, :start_node]}, {:authoring_document, [:blocks, :config, :errors, :page_type]}, {:example_briefing, [:date, :generated_at, {:pages, [:body]}, :read_at, :session_id]}, :source_libraries]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      agent_public: map["agent_public"],
      assessment_graph: OriginsSdk.Apps.AssessmentGraph.from_json(map["assessment_graph"]),
      authoring_document: OriginsSdk.Apps.AuthoringDocument.from_json(map["authoring_document"]),
      content_size: map["content_size"],
      courses: OriginsSdk.Apps.App.from_list(map["courses"]),
      cover_image_url: map["cover_image_url"],
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      enrollments: OriginsSdk.Apps.CourseEnrollment.from_list(map["enrollments"]),
      example_briefing: OriginsSdk.Apps.DailyBriefingResult.from_json(map["example_briefing"]),
      generation_error: map["generation_error"],
      generation_format: map["generation_format"],
      generation_prompt: map["generation_prompt"],
      generation_status: map["generation_status"],
      has_agent_state: map["has_agent_state"],
      id: map["id"],
      is_published: map["is_published"],
      markdoc_content: map["markdoc_content"],
      meta: map["meta"],
      origin_entity: OriginsSdk.Identity.OriginEntity.from_json(map["origin_entity"]),
      origin_entity_id: map["origin_entity_id"],
      page_type: map["page_type"],
      programs: OriginsSdk.Apps.App.from_list(map["programs"]),
      routed_course: OriginsSdk.Apps.App.from_json(map["routed_course"]),
      slug: map["slug"],
      source: map["source"],
      source_libraries: map["source_libraries"],
      title: map["title"],
      unlocked: map["unlocked"],
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"])
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
