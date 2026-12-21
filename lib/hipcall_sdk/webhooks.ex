defmodule HipcallSdk.Webhooks do
  @moduledoc """
  Webhook management, secret rotation, test delivery, delivery logs, resends, and event types endpoints.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List webhooks

  `GET /api/v3/webhooks`
  """
  @spec list_webhooks(keyword() | map(), struct()) :: HTTP.response()
  def list_webhooks(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "webhooks", [params: params], config)
  end

  @doc """
  Create a webhook

  `POST /api/v3/webhooks`
  """
  @spec create_webhook(map() | keyword(), struct()) :: HTTP.response()
  def create_webhook(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "webhooks", [body: params], config)
  end

  @doc """
  Get a webhook

  `GET /api/v3/webhooks/{id}`
  """
  @spec get_webhook(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_webhook(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "webhooks/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a webhook

  `PATCH /api/v3/webhooks/{id}`
  """
  @spec update_webhook(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_webhook(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "webhooks/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Delete a webhook

  `DELETE /api/v3/webhooks/{id}`
  """
  @spec delete_webhook(term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_webhook(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "webhooks/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Generate a new webhook signing secret

  `POST /api/v3/webhooks/{webhook_id}/rotate-secret`
  """
  @spec rotate_webhook_secret(term(), map() | keyword(), struct()) :: HTTP.response()
  def rotate_webhook_secret(webhook_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/rotate-secret", [body: params], config)
  end

  @doc """
  Send a test event to a webhook

  `POST /api/v3/webhooks/{webhook_id}/test`
  """
  @spec test_webhook(term(), map() | keyword(), struct()) :: HTTP.response()
  def test_webhook(webhook_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/test", [body: params], config)
  end

  @doc """
  List webhook deliveries

  `GET /api/v3/webhooks/{webhook_id}/deliveries`
  """
  @spec list_webhook_deliveries(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_webhook_deliveries(webhook_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/deliveries", [params: params], config)
  end

  @doc """
  Get a webhook delivery

  `GET /api/v3/webhooks/{webhook_id}/deliveries/{delivery_id}`
  """
  @spec get_webhook_delivery(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def get_webhook_delivery(webhook_id, delivery_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/deliveries/#{HTTP.encode_path_segment(delivery_id)}", [params: params], config)
  end

  @doc """
  Send a webhook delivery again

  `POST /api/v3/webhooks/{webhook_id}/deliveries/{delivery_id}/resend`
  """
  @spec resend_webhook_delivery(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def resend_webhook_delivery(webhook_id, delivery_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/deliveries/#{HTTP.encode_path_segment(delivery_id)}/resend", [body: params], config)
  end

  @doc """
  Send a webhook's failed deliveries again

  `POST /api/v3/webhooks/{webhook_id}/resend-failed`
  """
  @spec resend_failed_webhook_deliveries(term(), map() | keyword(), struct()) :: HTTP.response()
  def resend_failed_webhook_deliveries(webhook_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "webhooks/#{HTTP.encode_path_segment(webhook_id)}/resend-failed", [body: params], config)
  end

  @doc """
  List webhook event types

  `GET /api/v3/webhook-event-types`
  """
  @spec list_webhook_event_types(keyword() | map(), struct()) :: HTTP.response()
  def list_webhook_event_types(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "webhook-event-types", [params: params], config)
  end
end
