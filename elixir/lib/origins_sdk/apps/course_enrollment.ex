defmodule OriginsSdk.Apps.CourseEnrollment do
  @moduledoc """
  Mirror of `Origins.Apps.CourseEnrollment` over the wire.
  Generated — do not edit by hand.
  """

  @type t :: %__MODULE__{
    activity_completions: [OriginsSdk.Apps.CourseActivityCompletion.t()] | nil,
    app: OriginsSdk.Apps.App.t() | nil,
    app_id: String.t(),
    assessment_answers: map() | nil,
    character: OriginsSdk.Identity.OriginEntity.t() | nil,
    character_id: String.t(),
    course: OriginsSdk.Apps.GatedCoursePayload.t() | nil,
    created_at: DateTime.t(),
    current_personalization_id: String.t() | nil,
    current_phase_id: String.t() | nil,
    current_phase_started_at: DateTime.t() | nil,
    current_session_id: String.t() | nil,
    enrolled_at: DateTime.t() | nil,
    entered_session_ids: list(),
    id: String.t(),
    libraries: [OriginsSdk.Libraries.Library.t()] | nil,
    program_created_at: DateTime.t() | nil,
    reactivated_at: DateTime.t() | nil,
    settings: map() | nil,
    status: any(),
    streak_count: integer() | nil,
    streak_last_date: Date.t() | nil,
    unlocked: boolean() | nil,
    updated_at: DateTime.t(),
    user: OriginsSdk.Accounts.User.t() | nil,
    user_id: String.t()
    }

  defstruct [
    :activity_completions,
    :app,
    :app_id,
    :assessment_answers,
    :character,
    :character_id,
    :course,
    :created_at,
    :current_personalization_id,
    :current_phase_id,
    :current_phase_started_at,
    :current_session_id,
    :enrolled_at,
    :entered_session_ids,
    :id,
    :libraries,
    :program_created_at,
    :reactivated_at,
    :settings,
    :status,
    :streak_count,
    :streak_last_date,
    :unlocked,
    :updated_at,
    :user,
    :user_id
  ]

  @primitive_fields ~w(app_id assessment_answers character_id created_at current_personalization_id current_phase_id current_phase_started_at current_session_id enrolled_at entered_session_ids id program_created_at reactivated_at settings status streak_count streak_last_date unlocked updated_at user_id)a

  @doc "All primitive field atoms — used when caller passes `fields: :all`."
  def primitive_fields, do: @primitive_fields

  @doc "Every field as the server's field selector wants it: nested embedded and typed-struct attributes carry their own field lists."
  def field_tree, do: [:app_id, :assessment_answers, :character_id, :created_at, :current_personalization_id, :current_phase_id, :current_phase_started_at, :current_session_id, :enrolled_at, :entered_session_ids, :id, :program_created_at, :reactivated_at, :settings, :status, :streak_count, :streak_last_date, :unlocked, :updated_at, :user_id, {:course, [assessment_launches: [:activity_id, :app_id], enrollment: [:current_phase_id, :current_phase_started_at, :current_session_id, :enrolled_at, :entered_session_ids, :id, :settings, :status, :streak_count, :streak_last_date], gated_course: [{:activities, [{:assessment, [:app]}, :availability, :body, :content, {:contributors, [:avatar_url, :bio, :name, :ref, :role]}, :duration, :icon, :id, :image, :kind, :label, :mode, {:opens, [:after, :any_of, :at_least, :delay, :every]}, :optional, :phase, {:prompts, [:id, :kind, :label, :max, :min, :options, :order, :required]}, :recurrence, :session, :source_course, {:steps, [:body, :content, :duration, :id, :order, {:prompts, [:id, :kind, :label, :max, :min, :options, :order, :required]}, :required, :title]}, :title, {:video, [:caption, :path]}]}, :briefing_enabled, {:config, [:accent, :accent_foreground, :background, :border, :card, :card_foreground, :foreground, :gated, :gated_default_tab, :head, :logo, :name, :primary, :primary_foreground, :purchase_url, :segment, :streaks, :unit_label, :video_accent, :video_captions]}, {:contributors, [:avatar_url, :bio, :name, :ref, :role]}, :outcomes, {:phases, [:description, :id, :title, :weeks]}, {:sessions, [:description, :id, :index, {:opens, [:after, :any_of, :at_least, :delay, :every]}, :optional, :phase_id, :title]}, :source_libraries, {:transitions, [:at, :between, :body, :id, :title]}, :unit_label], state: [:available, :complete, :item_id, :progress, {:unlocks_when, [:activity_ids, :date, :reason, :type]}]]}]

  @doc false
  @spec from_json(map() | nil) :: t() | nil
  def from_json(nil), do: nil

  def from_json(map) when is_map(map) do
    %__MODULE__{
      activity_completions: OriginsSdk.Apps.CourseActivityCompletion.from_list(map["activity_completions"]),
      app: OriginsSdk.Apps.App.from_json(map["app"]),
      app_id: map["app_id"],
      assessment_answers: map["assessment_answers"],
      character: OriginsSdk.Identity.OriginEntity.from_json(map["character"]),
      character_id: map["character_id"],
      course: OriginsSdk.Apps.GatedCoursePayload.from_json(map["course"]),
      created_at: OriginsSdk.Internal.decode_datetime(map["created_at"]),
      current_personalization_id: map["current_personalization_id"],
      current_phase_id: map["current_phase_id"],
      current_phase_started_at: OriginsSdk.Internal.decode_datetime(map["current_phase_started_at"]),
      current_session_id: map["current_session_id"],
      enrolled_at: OriginsSdk.Internal.decode_datetime(map["enrolled_at"]),
      entered_session_ids: map["entered_session_ids"],
      id: map["id"],
      libraries: OriginsSdk.Libraries.Library.from_list(map["libraries"]),
      program_created_at: OriginsSdk.Internal.decode_datetime(map["program_created_at"]),
      reactivated_at: OriginsSdk.Internal.decode_datetime(map["reactivated_at"]),
      settings: map["settings"],
      status: map["status"],
      streak_count: map["streak_count"],
      streak_last_date: OriginsSdk.Internal.decode_date(map["streak_last_date"]),
      unlocked: map["unlocked"],
      updated_at: OriginsSdk.Internal.decode_datetime(map["updated_at"]),
      user: OriginsSdk.Accounts.User.from_json(map["user"]),
      user_id: map["user_id"]
    }
  end

  @doc false
  @spec from_list([map()] | nil) :: [t()] | nil
  def from_list(nil), do: nil
  def from_list(list) when is_list(list), do: Enum.map(list, &from_json/1)
end
