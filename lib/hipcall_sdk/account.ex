defmodule HipcallSdk.Account do
  @moduledoc """
  Account, users, brands, profile, SIP tokens, push tokens, mobile devices, and app installation endpoints.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List users

  `GET /api/v3/users`
  """
  @spec list_users(keyword() | map(), struct()) :: HTTP.response()
  def list_users(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "users", [params: params], config)
  end

  @doc """
  Get a user by ID

  `GET /api/v3/users/{id}`
  """
  @spec get_user(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_user(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "users/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a user

  `PATCH /api/v3/users/{id}`
  """
  @spec update_user(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_user(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "users/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update a user (PUT alias)

  `PUT /api/v3/users/{id}`
  """
  @spec replace_user(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace_user(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "users/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Get today's statistics for a user

  `GET /api/v3/users/{user_id}/stats/today`
  """
  @spec get_user_today_stats(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_user_today_stats(user_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "users/#{HTTP.encode_path_segment(user_id)}/stats/today", [params: params], config)
  end

  @doc """
  List brands

  `GET /api/v3/brands`
  """
  @spec list_brands(keyword() | map(), struct()) :: HTTP.response()
  def list_brands(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "brands", [params: params], config)
  end

  @doc """
  Get a brand

  `GET /api/v3/brands/{id}`
  """
  @spec get_brand(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_brand(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "brands/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Get the authenticated user's profile

  `GET /api/v3/profile`
  """
  @spec get_profile(keyword() | map(), struct()) :: HTTP.response()
  def get_profile(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "profile", [params: params], config)
  end

  @doc """
  Get today's statistics for the caller

  `GET /api/v3/profile/stats/today`
  """
  @spec get_profile_today_stats(keyword() | map(), struct()) :: HTTP.response()
  def get_profile_today_stats(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "profile/stats/today", [params: params], config)
  end

  @doc """
  Generate a SIP JWT token

  `POST /api/v3/sip/token`
  """
  @spec create_sip_token(map() | keyword(), struct()) :: HTTP.response()
  def create_sip_token(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "sip/token", [body: params], config)
  end

  @doc """
  Register a push notification token

  `POST /api/v3/push/token`
  """
  @spec create_push_token(map() | keyword(), struct()) :: HTTP.response()
  def create_push_token(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "push/token", [body: params], config)
  end

  @doc """
  Delete a push notification token

  `DELETE /api/v3/push/token`
  """
  @spec delete_push_token(keyword() | map(), struct()) :: HTTP.response()
  def delete_push_token(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "push/token", [params: params], config)
  end

  @doc """
  Register a mobile device

  `POST /api/v3/mobile/devices`
  """
  @spec create_mobile_device(map() | keyword(), struct()) :: HTTP.response()
  def create_mobile_device(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "mobile/devices", [body: params], config)
  end

  @doc """
  Update mobile device settings

  `PATCH /api/v3/mobile/devices/{device_id}`
  """
  @spec update_mobile_device(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_mobile_device(device_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "mobile/devices/#{HTTP.encode_path_segment(device_id)}", [body: params], config)
  end

  @doc """
  Unregister a mobile device

  `DELETE /api/v3/mobile/devices/{device_id}`
  """
  @spec delete_mobile_device(term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_mobile_device(device_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "mobile/devices/#{HTTP.encode_path_segment(device_id)}", [params: params], config)
  end

  @doc """
  Record an app installation's settings

  `PUT /api/v3/app-installations/{installation_uuid}/settings`
  """
  @spec update_app_installation_settings(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_app_installation_settings(installation_uuid, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "app-installations/#{HTTP.encode_path_segment(installation_uuid)}/settings", [body: params], config)
  end
end
