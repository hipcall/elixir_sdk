defmodule HipcallSdk.Inbox do
  @moduledoc """
  Omnichannel inbox, conversation, and messaging endpoints.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List inboxes

  `GET /api/v3/inbox`
  """
  @spec list_inboxes(keyword() | map(), struct()) :: HTTP.response()
  def list_inboxes(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "inbox", [params: params], config)
  end

  @doc """
  Get an inbox

  `GET /api/v3/inbox/{id}`
  """
  @spec get_inbox(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_inbox(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "inbox/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update an inbox

  `PATCH /api/v3/inbox/{id}`
  """
  @spec update_inbox(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_inbox(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "inbox/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update an inbox (PUT alias)

  `PUT /api/v3/inbox/{id}`
  """
  @spec replace_inbox(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace_inbox(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "inbox/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Send a WhatsApp template

  `POST /api/v3/inbox/{inbox_id}/messages/template`
  """
  @spec send_template_message(term(), map() | keyword(), struct()) :: HTTP.response()
  def send_template_message(inbox_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "inbox/#{HTTP.encode_path_segment(inbox_id)}/messages/template", [body: params], config)
  end

  @doc """
  Get a template send

  `GET /api/v3/inbox/{inbox_id}/messages/template/{id}`
  """
  @spec get_template_message(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def get_template_message(inbox_id, id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "inbox/#{HTTP.encode_path_segment(inbox_id)}/messages/template/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List conversations

  `GET /api/v3/conversations`
  """
  @spec list_conversations(keyword() | map(), struct()) :: HTTP.response()
  def list_conversations(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "conversations", [params: params], config)
  end

  @doc """
  Get a conversation by ID

  `GET /api/v3/conversations/{id}`
  """
  @spec get_conversation(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_conversation(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "conversations/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a conversation

  `PATCH /api/v3/conversations/{id}`
  """
  @spec update_conversation(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_conversation(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "conversations/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update a conversation (PUT alias)

  `PUT /api/v3/conversations/{id}`
  """
  @spec replace_conversation(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace_conversation(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "conversations/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  List messages in a conversation

  `GET /api/v3/conversations/{conversation_id}/messages`
  """
  @spec list_conversation_messages(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_conversation_messages(conversation_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "conversations/#{HTTP.encode_path_segment(conversation_id)}/messages", [params: params], config)
  end

  @doc """
  Send a text message to a conversation

  `POST /api/v3/conversations/{conversation_id}/messages/text`
  """
  @spec send_text_message(term(), map() | keyword(), struct()) :: HTTP.response()
  def send_text_message(conversation_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "conversations/#{HTTP.encode_path_segment(conversation_id)}/messages/text", [body: params], config)
  end
end
