defmodule HipcallSdk.Task do
  @moduledoc false

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @endpoint_url "tasks"

  @spec list(params :: keyword(), config :: map) ::
          {:ok, map()} | {:error, map()} | {:error, any()}
  def list(params, config \\ %Config{}) do
    Finch.build(
      :get,
      "#{url(config)}#{@endpoint_url}",
      header(config),
      body(params)
    )
    |> Finch.request(HipcallSdkFinch, receive_timeout: 600_000)
    |> case do
      {:ok, %Finch.Response{status: 200, body: body}} ->
        {:ok, body |> Jason.decode!()}

      {:ok, %Finch.Response{status: status, body: body, headers: headers}} ->
        {:error, %{status: status, body: body |> Jason.decode!(), headers: headers}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @spec get(id :: pos_integer(), config :: map) ::
          {:ok, map()} | {:error, map()} | {:error, any()}
  def get(id, config \\ %Config{}) do
    Finch.build(
      :get,
      "#{url(config)}#{@endpoint_url}/#{id}",
      header(config)
    )
    |> Finch.request(HipcallSdkFinch, receive_timeout: 600_000)
    |> case do
      {:ok, %Finch.Response{status: 200, body: body}} ->
        {:ok, body |> Jason.decode!()}

      {:ok, %Finch.Response{status: status, body: body, headers: headers}} ->
        {:error, %{status: status, body: body |> Jason.decode!(), headers: headers}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @spec create(params :: map(), config :: map) :: {:ok, map()} | {:error, map()} | {:error, any()}
  def create(params, config \\ %Config{}) do
    Finch.build(
      :post,
      "#{url(config)}#{@endpoint_url}",
      header(config),
      body(params)
    )
    |> Finch.request(HipcallSdkFinch, receive_timeout: 600_000)
    |> case do
      {:ok, %Finch.Response{status: 201, body: body}} ->
        {:ok, body |> Jason.decode!()}

      {:ok, %Finch.Response{status: status, body: body, headers: headers}} ->
        {:error, %{status: status, body: body |> Jason.decode!(), headers: headers}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc """
  Update a task

  `PATCH /api/v3/tasks/{id}`
  """
  @spec update(term(), map() | keyword(), struct()) :: HTTP.response()
  def update(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "tasks/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update a task (PUT alias)

  `PUT /api/v3/tasks/{id}`
  """
  @spec replace(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "tasks/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  List tags on a task

  `GET /api/v3/tasks/{task_id}/tags`
  """
  @spec list_tags(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_tags(task_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "tasks/#{HTTP.encode_path_segment(task_id)}/tags", [params: params], config)
  end

  @doc """
  Add a tag to a task

  `POST /api/v3/tasks/{task_id}/tags`
  """
  @spec create_tags(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_tags(task_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "tasks/#{HTTP.encode_path_segment(task_id)}/tags", [body: params], config)
  end

  @doc """
  Remove a tag from a task

  `DELETE /api/v3/tasks/{task_id}/tags/{id}`
  """
  @spec delete_tag(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_tag(task_id, id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "tasks/#{HTTP.encode_path_segment(task_id)}/tags/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List comments on a task

  `GET /api/v3/tasks/{task_id}/comments`
  """
  @spec list_comments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_comments(task_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "tasks/#{HTTP.encode_path_segment(task_id)}/comments", [params: params], config)
  end

  @doc """
  Add a comment to a task

  `POST /api/v3/tasks/{task_id}/comments`
  """
  @spec create_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_comment(task_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "tasks/#{HTTP.encode_path_segment(task_id)}/comments", [body: params], config)
  end

  defp body(params) do
    params |> Enum.into(%{}) |> Jason.encode!()
  end

  defp url(config) do
    config.api_url || Config.api_url()
  end

  defp header(config) do
    api_key = config.api_key || Config.api_key()

    [
      {"Authorization", "Bearer #{api_key}"},
      {"content-type", "application/json"}
    ]
  end
end
