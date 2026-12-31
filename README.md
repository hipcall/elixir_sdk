# HipcallSDK

Official Hipcall API Wrapper written in Elixir.

## Installation

```elixir
def deps do
  [
    {:hipcall_sdk, "~> 0.6.0"}
  ]
end
```

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/hipcall_sdk>.

## Configuration override

Client library configuration can be overwritten in runtime by passing a %HipcallSdk.Config{} 
struct as last argument of the function you need to use. For instance if you need to use a different 
api_key you can simply do:

```elixir
config_override = %HipcallSdk.Config{
  api_key: "mTRwVrbZ4aoHTyjMepleT3BlbkFJ7zZYazuN7F16XuY3WErl",
  api_url: "https://use.hipcall.com.tr/api/v3"
}
# pass the overriden configuration as last argument of the function
HipcallSdk.models(config_override)
```

## Use

Documentation for using, please check the `HipcallSdk` module and domain modules (`HipcallSdk.Account`, `HipcallSdk.Activities`, `HipcallSdk.ContactCentre`, `HipcallSdk.Feedback`, `HipcallSdk.Inbox`, `HipcallSdk.KnowledgeBase`, `HipcallSdk.PhoneSystem`, `HipcallSdk.Sales`, `HipcallSdk.Task`, `HipcallSdk.Webhooks`).

```elixir
# Tasks
HipcallSdk.task_list([limit: 10, offset: 1])
HipcallSdk.task_update(123, %{done: true})

# Phone System & Calls
HipcallSdk.calls_list([limit: 10])
HipcallSdk.call_get("call-uuid")
HipcallSdk.extension_call(101, %{number: "+905300000000"})

# Contact Centre
HipcallSdk.contacts_list([limit: 10])
HipcallSdk.lookup_by_phone([phone: "+905300000000"])

# Sales & Feedback
HipcallSdk.deals_list([limit: 10])
HipcallSdk.deal_mark_won(42, %{})
HipcallSdk.ideas_list([limit: 10])
HipcallSdk.idea_vote(15, %{})

# Webhooks & Knowledge Base
HipcallSdk.webhooks_list()
HipcallSdk.kb_contents_list()
```

## Roadmap

Covers all **215** Hipcall REST API v3 endpoints (100% OpenAPI v3 coverage):

- [x] Task (`task_list`, `task_get`, `task_create`, `task_update`, `task_replace`, tags & comments)
- [x] Phone system - call (`calls_list`, `call_get`, `announcement_call_create`, cards, comments, tags, disposition & deal)
- [x] Phone system - extensions, SIP connections & speed dials (`extensions_list`, `extension_call`, `sip_connections_list`, `sip_connection_reset_password`, `speed_dials_list`)
- [x] Phone system - greetings, numbers, teams, users & voicemails (`greetings_list`, `numbers_list`, `number_offerings_list`, `teams_list`, `users_list`, `user_update`, `user_replace`, `voicemails_list`, `dispositions_list`, `tags_list`)
- [x] Contact centre (`contacts_list`, `contact_create`, `companies_list`, `company_create`, lookups by phone/email/LinkedIn/website, consents, phones, emails, custom fields, tags & comments)
- [x] Inbox (`inboxes_list`, `conversations_list`, `conversation_text_message_send`, `inbox_template_message_send`)
- [x] Sales (`deals_list`, `deal_create`, `deal_stage_set`, `deal_mark_won`, `deal_mark_lost`, `deal_reopen`, line items, payment terms, automatic actions, payments, refunds, payment schedule, pipelines, products & customer portal sessions)
- [x] Feedback (`ideas_list`, `idea_create`, `idea_vote`, `idea_comment_create`, `idea_status_set`, `idea_merge`, ticket links & idea announcements)
- [x] Webhooks (`webhooks_list`, `webhook_create`, `webhook_rotate_secret`, `webhook_test`, deliveries, resend & event types)
- [x] Activities & Attribution (`activity_create`, `my_activities_list`, `activity_types_list`, contact/company/deal feeds & `attribution_create`)
- [x] Knowledge base, Media & Procedures (`kb_contents_list`, categories, articles, working copies, submissions, publish, media & procedures)
- [x] Account (`profile_get`, `profile_today_stats`, `brands_list`, `sip_token_create`, push tokens, mobile devices & app installation settings)

## Documentation & MCP

- **Hipcall Developers Knowledgebase (EN):** [https://developers.hipcall.com](https://developers.hipcall.com)
- **Hipcall Developers Knowledgebase (TR):** [https://developers.hipcall.com.tr](https://developers.hipcall.com.tr)
- **Connect Knowledgebase to AI via MCP (Claude, ChatGPT, Cursor, VS Code, etc.):**
  - **EN Guide:** [https://developers.hipcall.com/kb-mcp](https://developers.hipcall.com/kb-mcp) (MCP URL: `https://developers.hipcall.com/mcp`)
  - **TR Guide:** [https://developers.hipcall.com.tr/kb-mcp](https://developers.hipcall.com.tr/kb-mcp) (MCP URL: `https://developers.hipcall.com.tr/mcp`)

## All Hipcall Libraries

All [Hipcall](https://www.hipcall.com) libraries:

- [HipcallNodeSdk](https://github.com/hipcall/node_sdk) - Official Hipcall API Wrapper written in TypeScript/Node.js.
- [HipcallNodeWebrtcSdk](https://github.com/hipcall/node_webrtc_sdk) - Official Hipcall WebRTC & SIP JavaScript/TypeScript SDK.
- [HipcallPythonSdk](https://github.com/hipcall/python_sdk) - Official Hipcall API Wrapper written in Python.
- [HipcallDotnetSdk](https://github.com/hipcall/dotnet-sdk) - Official Hipcall API Wrapper written in C# / .NET.
- [HipcallSdk](https://github.com/hipcall/elixir_sdk) - Official Hipcall API Wrapper written in Elixir.
- [HipcallRubySdk](https://github.com/hipcall/ruby-sdk) - Official Hipcall API Wrapper written in Ruby.
- [HipcallPhpSdk](https://github.com/hipcall/php_sdk) - Official Hipcall API Wrapper written in PHP.
- [HipcallDisposableEmail](https://github.com/hipcall/hipcall_disposable_email) - Simple library checking the email's domain is disposable or not.
- [HipcallDeepgram](https://github.com/hipcall/hipcall_deepgram) - Unofficial Deepgram API Wrapper written in Elixir.
- [HipcallOpenai](https://github.com/hipcall/hipcall_openai) - Unofficial OpenAI API Wrapper written in Elixir.
- [HipcallWhichtech](https://github.com/hipcall/hipcall_whichtech) - Find out what the website is built with.