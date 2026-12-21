defmodule HipcallSdk.Sales do
  @moduledoc """
  Sales endpoints: deals, line items, payment terms, automatic actions, payments, refunds, payment schedule, pipelines, products, and customer portal sessions.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List deals

  `GET /api/v3/deals`
  """
  @spec list_deals(keyword() | map(), struct()) :: HTTP.response()
  def list_deals(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals", [params: params], config)
  end

  @doc """
  Create a deal

  `POST /api/v3/deals`
  """
  @spec create_deal(map() | keyword(), struct()) :: HTTP.response()
  def create_deal(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals", [body: params], config)
  end

  @doc """
  List deal custom field definitions

  `GET /api/v3/deals/custom-fields`
  """
  @spec list_deal_custom_fields(keyword() | map(), struct()) :: HTTP.response()
  def list_deal_custom_fields(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/custom-fields", [params: params], config)
  end

  @doc """
  Get a deal by ID

  `GET /api/v3/deals/{id}`
  """
  @spec get_deal(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_deal(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a deal

  `PATCH /api/v3/deals/{id}`
  """
  @spec update_deal(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_deal(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "deals/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  List comments on a deal

  `GET /api/v3/deals/{deal_id}/comments`
  """
  @spec list_deal_comments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_deal_comments(deal_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/#{HTTP.encode_path_segment(deal_id)}/comments", [params: params], config)
  end

  @doc """
  Add a comment to a deal

  `POST /api/v3/deals/{deal_id}/comments`
  """
  @spec create_deal_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_deal_comment(deal_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/comments", [body: params], config)
  end

  @doc """
  Set a deal's stage

  `POST /api/v3/deals/{id}/stage`
  """
  @spec set_deal_stage(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_deal_stage(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/stage", [body: params], config)
  end

  @doc """
  Mark a deal as won

  `POST /api/v3/deals/{id}/won`
  """
  @spec mark_deal_won(term(), map() | keyword(), struct()) :: HTTP.response()
  def mark_deal_won(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/won", [body: params], config)
  end

  @doc """
  Mark a deal as lost

  `POST /api/v3/deals/{id}/lost`
  """
  @spec mark_deal_lost(term(), map() | keyword(), struct()) :: HTTP.response()
  def mark_deal_lost(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/lost", [body: params], config)
  end

  @doc """
  Reopen a deal

  `POST /api/v3/deals/{id}/reopen`
  """
  @spec reopen_deal(term(), map() | keyword(), struct()) :: HTTP.response()
  def reopen_deal(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/reopen", [body: params], config)
  end

  @doc """
  Set a deal's line items

  `PUT /api/v3/deals/{id}/line-items`
  """
  @spec set_deal_line_items(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_deal_line_items(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "deals/#{HTTP.encode_path_segment(id)}/line-items", [body: params], config)
  end

  @doc """
  End a deal line early

  `POST /api/v3/deals/{id}/line-items/{line_id}/end-early`
  """
  @spec end_deal_line_item_early(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def end_deal_line_item_early(id, line_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/line-items/#{HTTP.encode_path_segment(line_id)}/end-early", [body: params], config)
  end

  @doc """
  Remove a deal line's early end

  `POST /api/v3/deals/{id}/line-items/{line_id}/end-early/cancel`
  """
  @spec cancel_deal_line_item_early_end(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def cancel_deal_line_item_early_end(id, line_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/line-items/#{HTTP.encode_path_segment(line_id)}/end-early/cancel", [body: params], config)
  end

  @doc """
  End a deal's subscription

  `POST /api/v3/deals/{id}/end`
  """
  @spec end_deal(term(), map() | keyword(), struct()) :: HTTP.response()
  def end_deal(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/end", [body: params], config)
  end

  @doc """
  Update a deal's end

  `PATCH /api/v3/deals/{id}/end`
  """
  @spec update_deal_end(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_deal_end(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "deals/#{HTTP.encode_path_segment(id)}/end", [body: params], config)
  end

  @doc """
  Remove a deal's end

  `POST /api/v3/deals/{id}/end/remove`
  """
  @spec remove_deal_end(term(), map() | keyword(), struct()) :: HTTP.response()
  def remove_deal_end(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(id)}/end/remove", [body: params], config)
  end

  @doc """
  Set a deal's payment terms

  `PUT /api/v3/deals/{deal_id}/payment-terms`
  """
  @spec set_deal_payment_terms(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_deal_payment_terms(deal_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "deals/#{HTTP.encode_path_segment(deal_id)}/payment-terms", [body: params], config)
  end

  @doc """
  Set a deal's automatic actions

  `PUT /api/v3/deals/{deal_id}/automatic-actions`
  """
  @spec set_deal_automatic_actions(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_deal_automatic_actions(deal_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "deals/#{HTTP.encode_path_segment(deal_id)}/automatic-actions", [body: params], config)
  end

  @doc """
  List a deal's payments

  `GET /api/v3/deals/{deal_id}/payments`
  """
  @spec list_deal_payments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_deal_payments(deal_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/#{HTTP.encode_path_segment(deal_id)}/payments", [params: params], config)
  end

  @doc """
  Record a payment

  `POST /api/v3/deals/{deal_id}/payments`
  """
  @spec create_deal_payment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_deal_payment(deal_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/payments", [body: params], config)
  end

  @doc """
  Record a refund

  `POST /api/v3/deals/{deal_id}/payments/{id}/refunds`
  """
  @spec refund_deal_payment(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def refund_deal_payment(deal_id, id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/payments/#{HTTP.encode_path_segment(id)}/refunds", [body: params], config)
  end

  @doc """
  Record what happens to the service after a refund

  `POST /api/v3/deals/{deal_id}/payments/{payment_id}/refunds/{id}/service`
  """
  @spec decide_deal_payment_refund(term(), term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def decide_deal_payment_refund(deal_id, payment_id, id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/payments/#{HTTP.encode_path_segment(payment_id)}/refunds/#{HTTP.encode_path_segment(id)}/service", [body: params], config)
  end

  @doc """
  Record a payment as void

  `POST /api/v3/deals/{deal_id}/payments/{id}/void`
  """
  @spec void_deal_payment(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def void_deal_payment(deal_id, id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/payments/#{HTTP.encode_path_segment(id)}/void", [body: params], config)
  end

  @doc """
  List a deal's payment schedule

  `GET /api/v3/deals/{deal_id}/payment-schedule`
  """
  @spec list_deal_payment_schedule(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_deal_payment_schedule(deal_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "deals/#{HTTP.encode_path_segment(deal_id)}/payment-schedule", [params: params], config)
  end

  @doc """
  Update a payment due

  `PATCH /api/v3/deals/{deal_id}/payment-schedule/{id}`
  """
  @spec update_deal_payment_schedule(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def update_deal_payment_schedule(deal_id, id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "deals/#{HTTP.encode_path_segment(deal_id)}/payment-schedule/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Record a payment due as processed

  `POST /api/v3/deals/{deal_id}/payment-schedule/{id}/fulfillments`
  """
  @spec fulfill_deal_payment_schedule(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def fulfill_deal_payment_schedule(deal_id, id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "deals/#{HTTP.encode_path_segment(deal_id)}/payment-schedule/#{HTTP.encode_path_segment(id)}/fulfillments", [body: params], config)
  end

  @doc """
  Set the answer for periods before the payment schedule

  `PUT /api/v3/deals/{deal_id}/payment-schedule/prior-answer`
  """
  @spec set_deal_payment_schedule_prior_answer(term(), map() | keyword(), struct()) :: HTTP.response()
  def set_deal_payment_schedule_prior_answer(deal_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "deals/#{HTTP.encode_path_segment(deal_id)}/payment-schedule/prior-answer", [body: params], config)
  end

  @doc """
  List payments

  `GET /api/v3/payments`
  """
  @spec list_payments(keyword() | map(), struct()) :: HTTP.response()
  def list_payments(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "payments", [params: params], config)
  end

  @doc """
  Record a payment as processed

  `POST /api/v3/payments/{id}/fulfillments`
  """
  @spec fulfill_payment(term(), map() | keyword(), struct()) :: HTTP.response()
  def fulfill_payment(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "payments/#{HTTP.encode_path_segment(id)}/fulfillments", [body: params], config)
  end

  @doc """
  List pipelines

  `GET /api/v3/pipelines`
  """
  @spec list_pipelines(keyword() | map(), struct()) :: HTTP.response()
  def list_pipelines(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "pipelines", [params: params], config)
  end

  @doc """
  List products

  `GET /api/v3/products`
  """
  @spec list_products(keyword() | map(), struct()) :: HTTP.response()
  def list_products(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "products", [params: params], config)
  end

  @doc """
  Get a product

  `GET /api/v3/products/{id}`
  """
  @spec get_product(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_product(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "products/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List product categories

  `GET /api/v3/product-categories`
  """
  @spec list_product_categories(keyword() | map(), struct()) :: HTTP.response()
  def list_product_categories(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "product-categories", [params: params], config)
  end

  @doc """
  Create a customer payment page link

  `POST /api/v3/customer_portal_sessions`
  """
  @spec create_customer_portal_session(map() | keyword(), struct()) :: HTTP.response()
  def create_customer_portal_session(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "customer_portal_sessions", [body: params], config)
  end
end
