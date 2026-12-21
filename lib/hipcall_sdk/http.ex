defmodule HipcallSdk.HTTP do
  @moduledoc false

  alias HipcallSdk.Config

  @receive_timeout 600_000

  @type response :: {:ok, map() | list() | binary()} | {:error, map()} | {:error, any()}

  @spec request(atom(), String.t(), keyword(), struct()) :: response()
  def request(method, path, opts \\ [], config \\ %Config{}) when is_struct(config) do
    params = Keyword.get(opts, :params, [])
    body = Keyword.get(opts, :body, nil)

    full_url = build_url(config, path, params)
    headers = build_headers(config, body)
    encoded_body = encode_body(body)

    Finch.build(method, full_url, headers, encoded_body)
    |> Finch.request(HipcallSdkFinch, receive_timeout: @receive_timeout)
    |> handle_response()
  end

  @spec encode_path_segment(term()) :: String.t()
  def encode_path_segment(value) do
    value
    |> to_string()
    |> URI.encode(&URI.char_unreserved?/1)
  end

  defp build_url(config, path, params) do
    base = (config.api_url || Config.api_url() || "https://use.hipcall.com/api/v3") |> to_string()
    clean_base = String.trim_trailing(base, "/")
    clean_path = String.trim_leading(path, "/")
    url = "#{clean_base}/#{clean_path}"

    case encode_query(params) do
      "" -> url
      query -> "#{url}?#{query}"
    end
  end

  defp encode_query(nil), do: ""
  defp encode_query([]), do: ""
  defp encode_query(map) when map == %{}, do: ""

  defp encode_query(params) when is_list(params) or is_map(params) do
    params
    |> flatten_query_params(nil)
    |> URI.encode_query()
  end

  defp flatten_query_params(params, prefix) when is_list(params) or is_map(params) do
    Enum.flat_map(params, fn
      {_k, nil} ->
        []

      {k, v} when is_map(v) ->
        key = format_query_key(prefix, k)
        flatten_query_params(v, key)

      {k, v} when is_list(v) ->
        key = format_query_key(prefix, k)

        if Keyword.keyword?(v) do
          flatten_query_params(v, key)
        else
          Enum.map(v, fn item -> {"#{key}[]", to_string(item)} end)
        end

      {k, v} ->
        [{format_query_key(prefix, k), to_string(v)}]
    end)
  end

  defp format_query_key(nil, key), do: to_string(key)
  defp format_query_key(prefix, key), do: "#{prefix}[#{key}]"

  defp build_headers(config, body) do
    api_key = config.api_key || Config.api_key()

    base_headers = [
      {"authorization", "Bearer #{api_key}"},
      {"accept", "application/json"}
    ]

    if is_nil(body) do
      base_headers
    else
      [{"content-type", "application/json"} | base_headers]
    end
  end

  defp encode_body(nil), do: nil

  defp encode_body(body) when is_list(body) do
    if Keyword.keyword?(body) do
      body |> Enum.into(%{}) |> Jason.encode!()
    else
      Jason.encode!(body)
    end
  end

  defp encode_body(body) when is_map(body), do: Jason.encode!(body)
  defp encode_body(body) when is_binary(body), do: body

  defp handle_response({:ok, %Finch.Response{status: status, body: body}})
       when status in 200..299 do
    {:ok, decode_body(body)}
  end

  defp handle_response({:ok, %Finch.Response{status: status, body: body, headers: headers}}) do
    {:error, %{status: status, body: decode_body(body), headers: headers}}
  end

  defp handle_response({:error, reason}) do
    {:error, reason}
  end

  defp decode_body(nil), do: %{}
  defp decode_body(""), do: %{}

  defp decode_body(body) when is_binary(body) do
    case Jason.decode(body) do
      {:ok, decoded} -> decoded
      {:error, _} -> body
    end
  end
end
