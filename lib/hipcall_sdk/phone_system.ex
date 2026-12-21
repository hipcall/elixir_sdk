defmodule HipcallSdk.PhoneSystem do
  @moduledoc """
  Phone system endpoints: calls, cards, comments, tags, dispositions, extensions, SIP connections, speed dials, greetings, numbers, teams, and voicemails.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List call records

  `GET /api/v3/calls`
  """
  @spec list_calls(keyword() | map(), struct()) :: HTTP.response()
  def list_calls(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls", [params: params], config)
  end

  @doc """
  Get a call record by ID

  `GET /api/v3/calls/{id}`
  """
  @spec get_call(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_call(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Place an announcement call

  `POST /api/v3/calls/announcement`
  """
  @spec create_announcement_call(map() | keyword(), struct()) :: HTTP.response()
  def create_announcement_call(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "calls/announcement", [body: params], config)
  end

  @doc """
  List cards sent during a call

  `GET /api/v3/calls/{call_id}/cards`
  """
  @spec list_call_cards(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_call_cards(call_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(call_id)}/cards", [params: params], config)
  end

  @doc """
  Send a card to a live call

  `POST /api/v3/calls/{call_id}/cards`
  """
  @spec create_call_card(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_call_card(call_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "calls/#{HTTP.encode_path_segment(call_id)}/cards", [body: params], config)
  end

  @doc """
  List comments on a call

  `GET /api/v3/calls/{call_id}/comments`
  """
  @spec list_call_comments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_call_comments(call_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(call_id)}/comments", [params: params], config)
  end

  @doc """
  Add a comment to a call

  `POST /api/v3/calls/{call_id}/comments`
  """
  @spec create_call_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_call_comment(call_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "calls/#{HTTP.encode_path_segment(call_id)}/comments", [body: params], config)
  end

  @doc """
  List tags on a call

  `GET /api/v3/calls/{call_id}/tags`
  """
  @spec list_call_tags(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_call_tags(call_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(call_id)}/tags", [params: params], config)
  end

  @doc """
  Add a tag to a call

  `POST /api/v3/calls/{call_id}/tags`
  """
  @spec create_call_tags(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_call_tags(call_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "calls/#{HTTP.encode_path_segment(call_id)}/tags", [body: params], config)
  end

  @doc """
  Remove a tag from a call

  `DELETE /api/v3/calls/{call_id}/tags/{id}`
  """
  @spec delete_call_tag(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_call_tag(call_id, id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "calls/#{HTTP.encode_path_segment(call_id)}/tags/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Get the disposition set on a call

  `GET /api/v3/calls/{call_id}/disposition`
  """
  @spec get_call_disposition(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_call_disposition(call_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(call_id)}/disposition", [params: params], config)
  end

  @doc """
  Set or replace a call's disposition

  `PUT /api/v3/calls/{call_id}/disposition`
  """
  @spec update_call_disposition(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_call_disposition(call_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "calls/#{HTTP.encode_path_segment(call_id)}/disposition", [body: params], config)
  end

  @doc """
  Get the deal of a call

  `GET /api/v3/calls/{call_id}/deal`
  """
  @spec get_call_deal(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_call_deal(call_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "calls/#{HTTP.encode_path_segment(call_id)}/deal", [params: params], config)
  end

  @doc """
  Set the deal of a call

  `PUT /api/v3/calls/{call_id}/deal`
  """
  @spec update_call_deal(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_call_deal(call_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "calls/#{HTTP.encode_path_segment(call_id)}/deal", [body: params], config)
  end

  @doc """
  List call dispositions

  `GET /api/v3/dispositions`
  """
  @spec list_dispositions(keyword() | map(), struct()) :: HTTP.response()
  def list_dispositions(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "dispositions", [params: params], config)
  end

  @doc """
  List extensions

  `GET /api/v3/extensions`
  """
  @spec list_extensions(keyword() | map(), struct()) :: HTTP.response()
  def list_extensions(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "extensions", [params: params], config)
  end

  @doc """
  Get an extension by ID

  `GET /api/v3/extensions/{id}`
  """
  @spec get_extension(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_extension(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "extensions/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Place an outbound call from an extension

  `POST /api/v3/extensions/{extension_id}/call`
  """
  @spec call_extension(term(), map() | keyword(), struct()) :: HTTP.response()
  def call_extension(extension_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "extensions/#{HTTP.encode_path_segment(extension_id)}/call", [body: params], config)
  end

  @doc """
  Place an outbound call from a user's device

  `POST /api/v3/users/{user_id}/call`
  """
  @spec call_user(term(), map() | keyword(), struct()) :: HTTP.response()
  def call_user(user_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "users/#{HTTP.encode_path_segment(user_id)}/call", [body: params], config)
  end

  @doc """
  List greetings

  `GET /api/v3/greetings`
  """
  @spec list_greetings(keyword() | map(), struct()) :: HTTP.response()
  def list_greetings(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "greetings", [params: params], config)
  end

  @doc """
  Get a greeting by ID

  `GET /api/v3/greetings/{id}`
  """
  @spec get_greeting(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_greeting(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "greetings/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List phone numbers

  `GET /api/v3/numbers`
  """
  @spec list_numbers(keyword() | map(), struct()) :: HTTP.response()
  def list_numbers(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "numbers", [params: params], config)
  end

  @doc """
  List numbers for sale

  `GET /api/v3/numbers/offerings`
  """
  @spec list_number_offerings(keyword() | map(), struct()) :: HTTP.response()
  def list_number_offerings(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "numbers/offerings", [params: params], config)
  end

  @doc """
  Get a phone number by ID

  `GET /api/v3/numbers/{id}`
  """
  @spec get_number(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_number(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "numbers/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List teams

  `GET /api/v3/teams`
  """
  @spec list_teams(keyword() | map(), struct()) :: HTTP.response()
  def list_teams(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "teams", [params: params], config)
  end

  @doc """
  Get a team by ID

  `GET /api/v3/teams/{id}`
  """
  @spec get_team(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_team(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "teams/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List voicemails

  `GET /api/v3/voicemails`
  """
  @spec list_voicemails(keyword() | map(), struct()) :: HTTP.response()
  def list_voicemails(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "voicemails", [params: params], config)
  end

  @doc """
  Get a voicemail by ID

  `GET /api/v3/voicemails/{id}`
  """
  @spec get_voicemail(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_voicemail(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "voicemails/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List SIP connections

  `GET /api/v3/sip-connections`
  """
  @spec list_sip_connections(keyword() | map(), struct()) :: HTTP.response()
  def list_sip_connections(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "sip-connections", [params: params], config)
  end

  @doc """
  Create a SIP connection

  `POST /api/v3/sip-connections`
  """
  @spec create_sip_connection(map() | keyword(), struct()) :: HTTP.response()
  def create_sip_connection(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "sip-connections", [body: params], config)
  end

  @doc """
  Get a SIP connection

  `GET /api/v3/sip-connections/{id}`
  """
  @spec get_sip_connection(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_sip_connection(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "sip-connections/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a SIP connection

  `PATCH /api/v3/sip-connections/{id}`
  """
  @spec update_sip_connection(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_sip_connection(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "sip-connections/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Generate a new password for a SIP connection

  `POST /api/v3/sip-connections/{id}/reset-password`
  """
  @spec reset_sip_connection_password(term(), map() | keyword(), struct()) :: HTTP.response()
  def reset_sip_connection_password(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "sip-connections/#{HTTP.encode_path_segment(id)}/reset-password", [body: params], config)
  end

  @doc """
  List speed dials

  `GET /api/v3/speed-dials`
  """
  @spec list_speed_dials(keyword() | map(), struct()) :: HTTP.response()
  def list_speed_dials(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "speed-dials", [params: params], config)
  end

  @doc """
  Create a speed dial

  `POST /api/v3/speed-dials`
  """
  @spec create_speed_dial(map() | keyword(), struct()) :: HTTP.response()
  def create_speed_dial(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "speed-dials", [body: params], config)
  end

  @doc """
  Get a speed dial

  `GET /api/v3/speed-dials/{id}`
  """
  @spec get_speed_dial(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_speed_dial(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "speed-dials/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a speed dial

  `PATCH /api/v3/speed-dials/{id}`
  """
  @spec update_speed_dial(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_speed_dial(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "speed-dials/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  List tags

  `GET /api/v3/tags`
  """
  @spec list_tags(keyword() | map(), struct()) :: HTTP.response()
  def list_tags(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "tags", [params: params], config)
  end
end
