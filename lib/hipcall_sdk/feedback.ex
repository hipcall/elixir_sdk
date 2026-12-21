defmodule HipcallSdk.Feedback do
  @moduledoc """
  Feedback board endpoints: ideas, votes, comments, status, merge, tickets, and idea announcements.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List ideas

  `GET /api/v3/ideas`
  """
  @spec list_ideas(keyword() | map(), struct()) :: HTTP.response()
  def list_ideas(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "ideas", [params: params], config)
  end

  @doc """
  Create an idea

  `POST /api/v3/ideas`
  """
  @spec create_idea(map() | keyword(), struct()) :: HTTP.response()
  def create_idea(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas", [body: params], config)
  end

  @doc """
  Get an idea

  `GET /api/v3/ideas/{id}`
  """
  @spec get_idea(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_idea(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "ideas/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update an idea

  `PATCH /api/v3/ideas/{id}`
  """
  @spec update_idea(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_idea(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "ideas/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Add a vote to an idea

  `POST /api/v3/ideas/{id}/votes`
  """
  @spec vote_idea(term(), map() | keyword(), struct()) :: HTTP.response()
  def vote_idea(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas/#{HTTP.encode_path_segment(id)}/votes", [body: params], config)
  end

  @doc """
  Add a comment to an idea

  `POST /api/v3/ideas/{id}/comments`
  """
  @spec create_idea_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_idea_comment(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas/#{HTTP.encode_path_segment(id)}/comments", [body: params], config)
  end

  @doc """
  Set an idea's status

  `POST /api/v3/ideas/{id}/status`
  """
  @spec set_idea_status(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_idea_status(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas/#{HTTP.encode_path_segment(id)}/status", [body: params], config)
  end

  @doc """
  Mark an idea as a duplicate

  `POST /api/v3/ideas/{id}/merge`
  """
  @spec merge_idea(term(), map() | keyword(), struct()) :: HTTP.response()
  def merge_idea(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas/#{HTTP.encode_path_segment(id)}/merge", [body: params], config)
  end

  @doc """
  Add a ticket link to an idea

  `POST /api/v3/ideas/{id}/tickets`
  """
  @spec link_idea_ticket(term(), map() | keyword(), struct()) :: HTTP.response()
  def link_idea_ticket(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "ideas/#{HTTP.encode_path_segment(id)}/tickets", [body: params], config)
  end

  @doc """
  Remove a ticket link from an idea

  `DELETE /api/v3/ideas/{id}/tickets/{ticket_id}`
  """
  @spec unlink_idea_ticket(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def unlink_idea_ticket(id, ticket_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "ideas/#{HTTP.encode_path_segment(id)}/tickets/#{HTTP.encode_path_segment(ticket_id)}", [params: params], config)
  end

  @doc """
  List announcements

  `GET /api/v3/idea-announcements`
  """
  @spec list_idea_announcements(keyword() | map(), struct()) :: HTTP.response()
  def list_idea_announcements(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "idea-announcements", [params: params], config)
  end

  @doc """
  Create an announcement

  `POST /api/v3/idea-announcements`
  """
  @spec create_idea_announcement(map() | keyword(), struct()) :: HTTP.response()
  def create_idea_announcement(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "idea-announcements", [body: params], config)
  end

  @doc """
  Publish an announcement

  `POST /api/v3/idea-announcements/{id}/publish`
  """
  @spec publish_idea_announcement(term(), map() | keyword(), struct()) :: HTTP.response()
  def publish_idea_announcement(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "idea-announcements/#{HTTP.encode_path_segment(id)}/publish", [body: params], config)
  end
end
