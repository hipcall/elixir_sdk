defmodule HipcallSdk.EndpointsTest do
  use ExUnit.Case, async: false

  alias HipcallSdk.Config

  setup_all do
    {:ok, agent} = Agent.start_link(fn -> nil end)
    {:ok, listen_socket} = :gen_tcp.listen(0, [:binary, packet: :http_bin, active: false, reuseaddr: true])
    {:ok, port} = :inet.port(listen_socket)

    _pid = spawn(fn -> accept_loop(listen_socket, agent) end)

    on_exit(fn ->
      :gen_tcp.close(listen_socket)
    end)

    config = %Config{
      api_key: "test-token",
      api_url: "http://127.0.0.1:#{port}/api/v3"
    }

    {:ok, config: config, agent: agent}
  end

  defp accept_loop(listen_socket, agent) do
    case :gen_tcp.accept(listen_socket) do
      {:ok, socket} ->
        handle_connection(socket, agent)
        accept_loop(listen_socket, agent)

      {:error, _} ->
        :ok
    end
  end

  defp handle_connection(socket, agent) do
    case :gen_tcp.recv(socket, 0, 5_000) do
      {:ok, {:http_request, method, {:abs_path, target}, _version}} ->
        headers = read_headers(socket, %{})
        content_length = headers |> Map.get("content-length", "0") |> String.to_integer()

        if content_length > 0 do
          :inet.setopts(socket, packet: :raw)
          {:ok, _body} = :gen_tcp.recv(socket, content_length, 5_000)
          :inet.setopts(socket, packet: :http_bin)
        end

        Agent.update(agent, fn _ ->
          %{
            method: to_string(method),
            target: to_string(target),
            auth: Map.get(headers, "authorization")
          }
        end)

        response_body = ~s({"ok":true,"data":{}})
        response =
          "HTTP/1.1 200 OK\r\n" <>
            "content-type: application/json\r\n" <>
            "content-length: #{byte_size(response_body)}\r\n" <>
            "connection: close\r\n\r\n" <>
            response_body

        :gen_tcp.send(socket, response)
        :gen_tcp.close(socket)

      _ ->
        :gen_tcp.close(socket)
    end
  end

  defp read_headers(socket, acc) do
    case :gen_tcp.recv(socket, 0, 5_000) do
      {:ok, {:http_header, _, name, _, value}} ->
        read_headers(socket, Map.put(acc, String.downcase(to_string(name)), to_string(value)))

      {:ok, :http_eoh} ->
        acc

      _ ->
        acc
    end
  end

  describe "all newly added OpenAPI v3 endpoints (212 endpoints)" do
    test "GET /api/v3/users via HipcallSdk.users_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.users_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/users?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/users/{id} via HipcallSdk.user_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.user_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/users/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/users/{id} via HipcallSdk.user_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.user_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/users/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/users/{id} via HipcallSdk.user_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.user_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/users/42"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/users/{user_id}/stats/today via HipcallSdk.user_today_stats", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.user_today_stats(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/users/42/stats/today?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/brands via HipcallSdk.brands_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.brands_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/brands?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/brands/{id} via HipcallSdk.brand_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.brand_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/brands/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/profile via HipcallSdk.profile_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.profile_get([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/profile?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/profile/stats/today via HipcallSdk.profile_today_stats", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.profile_today_stats([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/profile/stats/today?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/sip/token via HipcallSdk.sip_token_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_token_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/sip/token"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/push/token via HipcallSdk.push_token_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.push_token_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/push/token"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/push/token via HipcallSdk.push_token_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.push_token_delete([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/push/token?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/mobile/devices via HipcallSdk.mobile_device_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.mobile_device_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/mobile/devices"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/mobile/devices/{device_id} via HipcallSdk.mobile_device_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.mobile_device_update("uuid-123", %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/mobile/devices/uuid-123"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/mobile/devices/{device_id} via HipcallSdk.mobile_device_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.mobile_device_delete("uuid-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/mobile/devices/uuid-123?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/app-installations/{installation_uuid}/settings via HipcallSdk.app_installation_settings_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.app_installation_settings_update("uuid-123", %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/app-installations/uuid-123/settings"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/activities via HipcallSdk.activity_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.activity_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/activities"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/activity-types via HipcallSdk.activity_types_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.activity_types_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/activity-types?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/me/activities via HipcallSdk.my_activities_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.my_activities_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/me/activities?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/me/activities/last_seen via HipcallSdk.my_activities_last_seen_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.my_activities_last_seen_get([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/me/activities/last_seen?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/me/activities/last_seen via HipcallSdk.my_activities_last_seen_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.my_activities_last_seen_update(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/me/activities/last_seen"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/{contact_id}/activities via HipcallSdk.contact_activities_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_activities_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/42/activities?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/{company_id}/activities via HipcallSdk.company_activities_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_activities_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/42/activities?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/{deal_id}/activities via HipcallSdk.deal_activities_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_activities_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/42/activities?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/attribution via HipcallSdk.attribution_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.attribution_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/attribution"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts via HipcallSdk.contacts_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contacts_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts via HipcallSdk.contact_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/{id} via HipcallSdk.contact_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/contacts/{id} via HipcallSdk.contact_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/contacts/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/contacts/{id} via HipcallSdk.contact_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/contacts/42"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/contacts/{id}/assign via HipcallSdk.contact_assign", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_assign(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/contacts/42/assign"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/by-external-id/{external_id} via HipcallSdk.contact_get_by_external_id", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_get_by_external_id("ext-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/by-external-id/ext-123?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/custom-fields via HipcallSdk.contact_custom_fields_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_custom_fields_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/custom-fields?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/{contact_id}/consent via HipcallSdk.contact_consents_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_consents_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/42/consent?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts/{contact_id}/consent via HipcallSdk.contact_consent_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_consent_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts/42/consent"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/{contact_id}/tags via HipcallSdk.contact_tags_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_tags_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/42/tags?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts/{contact_id}/tags via HipcallSdk.contact_tags_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_tags_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts/42/tags"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/contacts/{contact_id}/tags/{id} via HipcallSdk.contact_tag_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_tag_delete(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/contacts/42/tags/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contacts/{contact_id}/comments via HipcallSdk.contact_comments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_comments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contacts/42/comments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts/{contact_id}/comments via HipcallSdk.contact_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts/{contact_id}/phones via HipcallSdk.contact_phones_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_phones_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts/42/phones"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/contacts/{contact_id}/phones/{number} via HipcallSdk.contact_phone_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_phone_delete(42, "+905301234567", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/contacts/42/phones/%2B905301234567?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contacts/{contact_id}/emails via HipcallSdk.contact_emails_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_emails_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contacts/42/emails"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/contacts/{contact_id}/emails/{email} via HipcallSdk.contact_email_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_email_delete(42, "user@example.com", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/contacts/42/emails/user%40example.com?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies via HipcallSdk.companies_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.companies_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/companies via HipcallSdk.company_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/companies"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/{id} via HipcallSdk.company_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/companies/{id} via HipcallSdk.company_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/companies/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/companies/{id} via HipcallSdk.company_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/companies/42"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/companies/{id}/assign via HipcallSdk.company_assign", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_assign(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/companies/42/assign"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/by-external-id/{external_id} via HipcallSdk.company_get_by_external_id", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_get_by_external_id("ext-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/by-external-id/ext-123?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/custom-fields via HipcallSdk.company_custom_fields_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_custom_fields_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/custom-fields?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/{company_id}/tags via HipcallSdk.company_tags_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_tags_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/42/tags?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/companies/{company_id}/tags via HipcallSdk.company_tags_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_tags_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/companies/42/tags"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/companies/{company_id}/tags/{id} via HipcallSdk.company_tag_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_tag_delete(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/companies/42/tags/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/companies/{company_id}/comments via HipcallSdk.company_comments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_comments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/companies/42/comments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/companies/{company_id}/comments via HipcallSdk.company_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/companies/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/companies/{company_id}/phones via HipcallSdk.company_phones_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_phones_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/companies/42/phones"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/companies/{company_id}/phones/{number} via HipcallSdk.company_phone_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_phone_delete(42, "+905301234567", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/companies/42/phones/%2B905301234567?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/companies/{company_id}/emails via HipcallSdk.company_emails_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_emails_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/companies/42/emails"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/companies/{company_id}/emails/{email} via HipcallSdk.company_email_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.company_email_delete(42, "user@example.com", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/companies/42/emails/user%40example.com?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/lookup/by_phone via HipcallSdk.lookup_by_phone", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.lookup_by_phone([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/lookup/by_phone?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/lookup/by_email via HipcallSdk.lookup_by_email", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.lookup_by_email([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/lookup/by_email?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/lookup/by_linkedin via HipcallSdk.lookup_by_linkedin", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.lookup_by_linkedin([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/lookup/by_linkedin?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/lookup/by_website via HipcallSdk.lookup_by_website", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.lookup_by_website([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/lookup/by_website?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/sources via HipcallSdk.sources_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sources_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/sources?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/sectors via HipcallSdk.sectors_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sectors_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/sectors?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/life-cycles via HipcallSdk.life_cycles_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.life_cycles_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/life-cycles?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/employee-sizes via HipcallSdk.employee_sizes_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.employee_sizes_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/employee-sizes?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contact-center/attributes via HipcallSdk.contact_center_attributes_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.contact_center_attributes_get([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contact-center/attributes?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/ideas via HipcallSdk.ideas_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.ideas_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/ideas?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas via HipcallSdk.idea_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/ideas/{id} via HipcallSdk.idea_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/ideas/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/ideas/{id} via HipcallSdk.idea_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/ideas/42"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas/{id}/votes via HipcallSdk.idea_vote", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_vote(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas/42/votes"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas/{id}/comments via HipcallSdk.idea_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas/{id}/status via HipcallSdk.idea_status_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_status_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas/42/status"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas/{id}/merge via HipcallSdk.idea_merge", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_merge(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas/42/merge"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/ideas/{id}/tickets via HipcallSdk.idea_ticket_link", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_ticket_link(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/ideas/42/tickets"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/ideas/{id}/tickets/{ticket_id} via HipcallSdk.idea_ticket_unlink", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_ticket_unlink(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/ideas/42/tickets/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/idea-announcements via HipcallSdk.idea_announcements_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_announcements_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/idea-announcements?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/idea-announcements via HipcallSdk.idea_announcement_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_announcement_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/idea-announcements"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/idea-announcements/{id}/publish via HipcallSdk.idea_announcement_publish", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.idea_announcement_publish(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/idea-announcements/42/publish"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/inbox via HipcallSdk.inboxes_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inboxes_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/inbox?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/inbox/{id} via HipcallSdk.inbox_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inbox_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/inbox/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/inbox/{id} via HipcallSdk.inbox_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inbox_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/inbox/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/inbox/{id} via HipcallSdk.inbox_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inbox_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/inbox/42"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/inbox/{inbox_id}/messages/template via HipcallSdk.inbox_template_message_send", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inbox_template_message_send(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/inbox/42/messages/template"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/inbox/{inbox_id}/messages/template/{id} via HipcallSdk.inbox_template_message_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.inbox_template_message_get(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/inbox/42/messages/template/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/conversations via HipcallSdk.conversations_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversations_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/conversations?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/conversations/{id} via HipcallSdk.conversation_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversation_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/conversations/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/conversations/{id} via HipcallSdk.conversation_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversation_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/conversations/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/conversations/{id} via HipcallSdk.conversation_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversation_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/conversations/42"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/conversations/{conversation_id}/messages via HipcallSdk.conversation_messages_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversation_messages_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/conversations/42/messages?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/conversations/{conversation_id}/messages/text via HipcallSdk.conversation_text_message_send", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.conversation_text_message_send(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/conversations/42/messages/text"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contents via HipcallSdk.kb_contents_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_contents_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contents?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contents/{id} via HipcallSdk.kb_content_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_content_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contents/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contents/{content_id}/categories via HipcallSdk.kb_categories_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_categories_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contents/42/categories?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contents/{content_id}/categories via HipcallSdk.kb_category_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_category_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contents/42/categories"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/contents/{content_id}/categories/order via HipcallSdk.kb_categories_reorder", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_categories_reorder(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/contents/42/categories/order"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/categories/{id} via HipcallSdk.kb_category_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_category_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/categories/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/categories/{id}/articles/order via HipcallSdk.kb_category_articles_reorder", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_category_articles_reorder(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/categories/42/articles/order"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/contents/{content_id}/articles via HipcallSdk.kb_articles_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_articles_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/contents/42/articles?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contents/{content_id}/articles via HipcallSdk.kb_article_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contents/42/articles"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/contents/{content_id}/articles/by-key/{external_key} via HipcallSdk.kb_article_upsert_by_key", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_upsert_by_key(42, "ext-123", %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/contents/42/articles/by-key/ext-123"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/contents/{content_id}/articles/text-matches via HipcallSdk.kb_article_text_matches", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_text_matches(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/contents/42/articles/text-matches"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/articles/{id} via HipcallSdk.kb_article_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/articles/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/articles/{id} via HipcallSdk.kb_article_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/articles/42"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/articles/{id}/publish via HipcallSdk.kb_article_publish", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_publish(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/articles/42/publish"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/articles/{id}/working-copy via HipcallSdk.kb_article_working_copy_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_working_copy_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/articles/42/working-copy?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/articles/{id}/working-copy via HipcallSdk.kb_article_working_copy_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_working_copy_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/articles/42/working-copy"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/articles/{id}/working-copy via HipcallSdk.kb_article_working_copy_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_working_copy_delete(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/articles/42/working-copy?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/articles/{id}/submit via HipcallSdk.kb_article_submit", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_submit(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/articles/42/submit"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/articles/{id}/submit via HipcallSdk.kb_article_withdraw_submission", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.kb_article_withdraw_submission(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/articles/42/submit?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/media via HipcallSdk.media_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.media_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/media?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/media via HipcallSdk.media_upload", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.media_upload(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/media"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/media/{uuid} via HipcallSdk.media_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.media_get("uuid-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/media/uuid-123?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/media/{uuid}/usages via HipcallSdk.media_usages_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.media_usages_list("uuid-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/media/uuid-123/usages?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/procedures via HipcallSdk.procedures_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.procedures_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/procedures?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/procedures/{uuid} via HipcallSdk.procedure_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.procedure_get("uuid-123", [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/procedures/uuid-123?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls via HipcallSdk.calls_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.calls_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{id} via HipcallSdk.call_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/calls/announcement via HipcallSdk.announcement_call_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.announcement_call_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/calls/announcement"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{call_id}/cards via HipcallSdk.call_cards_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_cards_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42/cards?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/calls/{call_id}/cards via HipcallSdk.call_card_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_card_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/calls/42/cards"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{call_id}/comments via HipcallSdk.call_comments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_comments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42/comments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/calls/{call_id}/comments via HipcallSdk.call_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/calls/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{call_id}/tags via HipcallSdk.call_tags_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_tags_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42/tags?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/calls/{call_id}/tags via HipcallSdk.call_tags_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_tags_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/calls/42/tags"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/calls/{call_id}/tags/{id} via HipcallSdk.call_tag_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_tag_delete(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/calls/42/tags/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{call_id}/disposition via HipcallSdk.call_disposition_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_disposition_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42/disposition?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/calls/{call_id}/disposition via HipcallSdk.call_disposition_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_disposition_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/calls/42/disposition"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/calls/{call_id}/deal via HipcallSdk.call_deal_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_deal_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/calls/42/deal?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/calls/{call_id}/deal via HipcallSdk.call_deal_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.call_deal_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/calls/42/deal"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/dispositions via HipcallSdk.dispositions_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.dispositions_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/dispositions?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/extensions via HipcallSdk.extensions_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.extensions_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/extensions?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/extensions/{id} via HipcallSdk.extension_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.extension_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/extensions/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/extensions/{extension_id}/call via HipcallSdk.extension_call", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.extension_call(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/extensions/42/call"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/users/{user_id}/call via HipcallSdk.user_call", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.user_call(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/users/42/call"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/greetings via HipcallSdk.greetings_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.greetings_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/greetings?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/greetings/{id} via HipcallSdk.greeting_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.greeting_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/greetings/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/numbers via HipcallSdk.numbers_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.numbers_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/numbers?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/numbers/offerings via HipcallSdk.number_offerings_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.number_offerings_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/numbers/offerings?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/numbers/{id} via HipcallSdk.number_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.number_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/numbers/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/teams via HipcallSdk.teams_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.teams_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/teams?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/teams/{id} via HipcallSdk.team_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.team_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/teams/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/voicemails via HipcallSdk.voicemails_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.voicemails_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/voicemails?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/voicemails/{id} via HipcallSdk.voicemail_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.voicemail_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/voicemails/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/sip-connections via HipcallSdk.sip_connections_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_connections_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/sip-connections?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/sip-connections via HipcallSdk.sip_connection_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_connection_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/sip-connections"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/sip-connections/{id} via HipcallSdk.sip_connection_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_connection_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/sip-connections/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/sip-connections/{id} via HipcallSdk.sip_connection_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_connection_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/sip-connections/42"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/sip-connections/{id}/reset-password via HipcallSdk.sip_connection_reset_password", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.sip_connection_reset_password(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/sip-connections/42/reset-password"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/speed-dials via HipcallSdk.speed_dials_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.speed_dials_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/speed-dials?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/speed-dials via HipcallSdk.speed_dial_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.speed_dial_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/speed-dials"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/speed-dials/{id} via HipcallSdk.speed_dial_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.speed_dial_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/speed-dials/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/speed-dials/{id} via HipcallSdk.speed_dial_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.speed_dial_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/speed-dials/42"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/tags via HipcallSdk.tags_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.tags_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/tags?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals via HipcallSdk.deals_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deals_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals via HipcallSdk.deal_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/custom-fields via HipcallSdk.deal_custom_fields_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_custom_fields_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/custom-fields?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/{id} via HipcallSdk.deal_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/deals/{id} via HipcallSdk.deal_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/deals/42"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/{deal_id}/comments via HipcallSdk.deal_comments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_comments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/42/comments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/comments via HipcallSdk.deal_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/stage via HipcallSdk.deal_stage_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_stage_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/stage"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/won via HipcallSdk.deal_mark_won", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_mark_won(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/won"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/lost via HipcallSdk.deal_mark_lost", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_mark_lost(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/lost"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/reopen via HipcallSdk.deal_reopen", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_reopen(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/reopen"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/deals/{id}/line-items via HipcallSdk.deal_line_items_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_line_items_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/deals/42/line-items"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/line-items/{line_id}/end-early via HipcallSdk.deal_line_item_end_early", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_line_item_end_early(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/line-items/42/end-early"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/line-items/{line_id}/end-early/cancel via HipcallSdk.deal_line_item_end_early_cancel", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_line_item_end_early_cancel(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/line-items/42/end-early/cancel"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/end via HipcallSdk.deal_end", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_end(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/end"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/deals/{id}/end via HipcallSdk.deal_end_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_end_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/deals/42/end"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{id}/end/remove via HipcallSdk.deal_end_remove", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_end_remove(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/end/remove"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/deals/{deal_id}/payment-terms via HipcallSdk.deal_payment_terms_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_terms_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/deals/42/payment-terms"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/deals/{deal_id}/automatic-actions via HipcallSdk.deal_automatic_actions_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_automatic_actions_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/deals/42/automatic-actions"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/{deal_id}/payments via HipcallSdk.deal_payments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/42/payments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/payments via HipcallSdk.deal_payment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/payments"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/payments/{id}/refunds via HipcallSdk.deal_payment_refund", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_refund(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/payments/42/refunds"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/payments/{payment_id}/refunds/{id}/service via HipcallSdk.deal_payment_refund_decide", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_refund_decide(42, 42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/payments/42/refunds/42/service"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/payments/{id}/void via HipcallSdk.deal_payment_void", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_void(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/payments/42/void"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/deals/{deal_id}/payment-schedule via HipcallSdk.deal_payment_schedule_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_schedule_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/deals/42/payment-schedule?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/deals/{deal_id}/payment-schedule/{id} via HipcallSdk.deal_payment_schedule_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_schedule_update(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/deals/42/payment-schedule/42"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/deals/{deal_id}/payment-schedule/{id}/fulfillments via HipcallSdk.deal_payment_schedule_fulfill", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_schedule_fulfill(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/deals/42/payment-schedule/42/fulfillments"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/deals/{deal_id}/payment-schedule/prior-answer via HipcallSdk.deal_payment_schedule_prior_answer_set", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.deal_payment_schedule_prior_answer_set(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/deals/42/payment-schedule/prior-answer"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/payments via HipcallSdk.payments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.payments_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/payments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/payments/{id}/fulfillments via HipcallSdk.payment_fulfill", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.payment_fulfill(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/payments/42/fulfillments"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/pipelines via HipcallSdk.pipelines_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.pipelines_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/pipelines?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/products via HipcallSdk.products_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.products_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/products?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/products/{id} via HipcallSdk.product_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.product_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/products/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/product-categories via HipcallSdk.product_categories_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.product_categories_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/product-categories?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/customer_portal_sessions via HipcallSdk.customer_portal_session_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.customer_portal_session_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/customer_portal_sessions"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/tasks/{id} via HipcallSdk.task_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/tasks/42"
      assert req.auth == "Bearer test-token"
    end

    test "PUT /api/v3/tasks/{id} via HipcallSdk.task_replace", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_replace(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PUT"
      assert req.target == "/api/v3/tasks/42"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/tasks/{task_id}/tags via HipcallSdk.task_tags_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_tags_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/tasks/42/tags?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/tasks/{task_id}/tags via HipcallSdk.task_tags_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_tags_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/tasks/42/tags"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/tasks/{task_id}/tags/{id} via HipcallSdk.task_tag_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_tag_delete(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/tasks/42/tags/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/tasks/{task_id}/comments via HipcallSdk.task_comments_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_comments_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/tasks/42/comments?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/tasks/{task_id}/comments via HipcallSdk.task_comment_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.task_comment_create(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/tasks/42/comments"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/webhooks via HipcallSdk.webhooks_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhooks_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/webhooks?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/webhooks via HipcallSdk.webhook_create", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_create(%{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/webhooks"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/webhooks/{id} via HipcallSdk.webhook_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_get(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/webhooks/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "PATCH /api/v3/webhooks/{id} via HipcallSdk.webhook_update", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_update(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "PATCH"
      assert req.target == "/api/v3/webhooks/42"
      assert req.auth == "Bearer test-token"
    end

    test "DELETE /api/v3/webhooks/{id} via HipcallSdk.webhook_delete", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_delete(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "DELETE"
      assert req.target == "/api/v3/webhooks/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/webhooks/{webhook_id}/rotate-secret via HipcallSdk.webhook_rotate_secret", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_rotate_secret(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/webhooks/42/rotate-secret"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/webhooks/{webhook_id}/test via HipcallSdk.webhook_test", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_test(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/webhooks/42/test"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/webhooks/{webhook_id}/deliveries via HipcallSdk.webhook_deliveries_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_deliveries_list(42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/webhooks/42/deliveries?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/webhooks/{webhook_id}/deliveries/{delivery_id} via HipcallSdk.webhook_delivery_get", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_delivery_get(42, 42, [limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/webhooks/42/deliveries/42?limit=10"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/webhooks/{webhook_id}/deliveries/{delivery_id}/resend via HipcallSdk.webhook_delivery_resend", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_delivery_resend(42, 42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/webhooks/42/deliveries/42/resend"
      assert req.auth == "Bearer test-token"
    end

    test "POST /api/v3/webhooks/{webhook_id}/resend-failed via HipcallSdk.webhook_deliveries_resend_failed", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_deliveries_resend_failed(42, %{sample: true}, config)
      req = Agent.get(agent, & &1)
      assert req.method == "POST"
      assert req.target == "/api/v3/webhooks/42/resend-failed"
      assert req.auth == "Bearer test-token"
    end

    test "GET /api/v3/webhook-event-types via HipcallSdk.webhook_event_types_list", %{config: config, agent: agent} do
      assert {:ok, %{"ok" => true}} = HipcallSdk.webhook_event_types_list([limit: 10], config)
      req = Agent.get(agent, & &1)
      assert req.method == "GET"
      assert req.target == "/api/v3/webhook-event-types?limit=10"
      assert req.auth == "Bearer test-token"
    end
  end
end
