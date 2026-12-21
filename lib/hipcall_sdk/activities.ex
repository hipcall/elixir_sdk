defmodule HipcallSdk.Activities do
  @moduledoc """
  Activity feed, activity types, and marketing attribution endpoints.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  Record an activity

  `POST /api/v3/activities`
  """
  @spec create(map() | keyword(), struct()) :: HTTP.response()
  def create(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "activities", [body: params], config)
  end

  @doc """
  List activity types

  `GET /api/v3/activity-types`
  """
  @spec list_types(keyword() | map(), struct()) :: HTTP.response()
  def list_types(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "activity-types", [params: params], config)
  end

  @doc """
  List activities on records assigned to you

  `GET /api/v3/me/activities`
  """
  @spec list_my_activities(keyword() | map(), struct()) :: HTTP.response()
  def list_my_activities(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "me/activities", [params: params], config)
  end

  @doc """
  Get your activity feed read position

  `GET /api/v3/me/activities/last_seen`
  """
  @spec get_my_activities_last_seen(keyword() | map(), struct()) :: HTTP.response()
  def get_my_activities_last_seen(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "me/activities/last_seen", [params: params], config)
  end

  @doc """
  Set your activity feed read position

  `PUT /api/v3/me/activities/last_seen`
  """
  @spec update_my_activities_last_seen(map() | keyword(), struct()) :: HTTP.response()
  def update_my_activities_last_seen(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "me/activities/last_seen", [body: params], config)
  end

  @doc """
  List a contact's activities

  `GET /api/v3/contacts/{contact_id}/activities`
  """
  @spec list_contact_activities(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_contact_activities(contact_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/#{HTTP.encode_path_segment(contact_id)}/activities", [params: params], config)
  end

  @doc """
  List a company's activities

  `GET /api/v3/companies/{company_id}/activities`
  """
  @spec list_company_activities(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_company_activities(company_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/#{HTTP.encode_path_segment(company_id)}/activities", [params: params], config)
  end

  @doc """
  List a deal's activities

  `GET /api/v3/deals/{deal_id}/activities`
  """
  @spec list_deal_activities(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_deal_activities(deal_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/#{HTTP.encode_path_segment(deal_id)}/activities", [params: params], config)
  end

  @doc """
  Record an attribution touch

  `POST /api/v3/attribution`
  """
  @spec create_attribution(map() | keyword(), struct()) :: HTTP.response()
  def create_attribution(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "attribution", [body: params], config)
  end
end
