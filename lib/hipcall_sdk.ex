defmodule HipcallSdk do
  @moduledoc """
  Documentation for `HipcallSdk`.

  ## Tasks
  https://use.hipcall.com.tr/api-docs/#/Task

  """

  alias HipcallSdk.Config
  alias HipcallSdk.Task
  alias HipcallSdk.Account
  alias HipcallSdk.Activities
  alias HipcallSdk.ContactCentre
  alias HipcallSdk.Feedback
  alias HipcallSdk.Inbox
  alias HipcallSdk.KnowledgeBase
  alias HipcallSdk.PhoneSystem
  alias HipcallSdk.Sales
  alias HipcallSdk.Webhooks

  @task_list_schema [
    limit: [
      type: :integer,
      doc: """
      Pagination limit.
      """,
      default: 10
    ],
    offset: [
      type: :integer,
      doc: """
      Pagination offset.
      """,
      default: 1
    ],
    q: [
      type: :string,
      doc: """
      Search query.
      """
    ],
    sort: [
      type: :string,
      doc: """
      Sort options.
      """,
      default: "id.asc"
    ]
  ]

  @task_create_schema [
    name: [
      type: :string,
      doc: """
      Task name.
      """,
      required: true
    ],
    description: [
      type: :string,
      doc: """
      Task description.
      """
    ],
    assign_to_user_id: [
      type: :integer,
      doc: """
      Assign to user id.
      """
    ],
    auto_assign_to_user: [
      type: :boolean,
      doc: """
      Auto assign to user.
      """,
      default: false
    ],
    company_ids: [
      type: {:list, :integer},
      doc: """
      Company ids.
      """,
      default: []
    ],
    contact_ids: [
      type: {:list, :integer},
      doc: """
      Contact ids.
      """,
      default: []
    ],
    deal_ids: [
      type: {:list, :integer},
      doc: """
      Deal ids.
      """,
      default: []
    ],
    due_date: [
      type: :string,
      doc: """
      Due date.
      """
    ],
    priority: [
      type: :string,
      doc: """
      Task priority.
      """
    ],
    task_list_id: [
      type: :integer,
      doc: """
      Task task_list_id.
      """
    ]
  ]

  @doc """
  Get task list

  ## Examples

      iex> task_list_params = [limit: 10, offset: 1, sort: "id.asc"]
      iex> HipcallSdk.task_list(task_list_params)

  ## Arguments

  #{NimbleOptions.docs(@task_list_schema)}

  ## Options

  - config :: struct()

  ## Raises

  There is no exception.

  ## Returns

  {:ok, map()} | {:error, map()} | {:error, any()}

  """
  @spec task_list(params :: keyword(), config :: struct()) ::
          {:ok, map()} | {:error, map()} | {:error, any()}
  def task_list(params, config \\ %Config{}) when is_struct(config) do
    NimbleOptions.validate!(params, @task_list_schema)
    Task.list(params, config)
  end

  @doc """
  Get task

  ## Examples

      iex> HipcallSdk.task_get(11184)
      {:ok,
      %{
        "data" => %{
          "assign_to_user_id" => 826,
          "description" => "Task description",
          "done" => false,
          "done_at" => nil,
          "due_date" => nil,
          "id" => 11184,
          "name" => "Follow up",
          "priority" => "medium"
        }
      }}

  ## Arguments

  - id :: pos_integer()
  - config :: struct()

  ## Options

  There is no options.

  ## Raises

  There is no exceptions.

  ## Returns

  - {:ok, map()} | {:error, map()} | {:error, any()}

  """
  @spec task_get(id :: pos_integer(), config :: struct()) ::
          {:ok, map()} | {:error, map()} | {:error, any()}
  def task_get(id, config \\ %Config{}) when is_struct(config) do
    Task.get(id, config)
  end

  @doc """
  Create a new docs

  ## Examples

      iex> task_create_params = [name: "Task 1", description: "Task one description", auto_assign_to_user: true]
      iex> HipcallSdk.task_create(task_create_params)
      ...> {:ok,
      ...>   %{
      ...>     "data" => %{
      ...>       "assign_to_user_id" => nil,
      ...>       "description" => "Task one description",
      ...>       "done" => false,
      ...>       "done_at" => nil,
      ...>       "due_date" => nil,
      ...>       "id" => 11440,
      ...>       "name" => "Task 1",
      ...>       "priority" => nil
      ...>     }
      ...>   }}

  ## Arguments

      #{NimbleOptions.docs(@task_create_schema)}

  ## Options

  - config :: struct()

  ## Raises

  There is no exception.

  ## Returns

  {:ok, map()} | {:error, map()} | {:error, any()}

  """
  @spec task_create(params :: map(), config :: struct()) ::
          {:ok, map()} | {:error, map()} | {:error, any()}
  def task_create(params, config \\ %Config{}) when is_struct(config) do
    NimbleOptions.validate!(params, @task_create_schema)
    Task.create(params, config)
  end

  # Account
  defdelegate users_list(params \\ [], config \\ %Config{}), to: Account, as: :list_users
  defdelegate user_get(id, params \\ [], config \\ %Config{}), to: Account, as: :get_user
  defdelegate user_update(id, params \\ %{}, config \\ %Config{}), to: Account, as: :update_user
  defdelegate user_replace(id, params \\ %{}, config \\ %Config{}), to: Account, as: :replace_user
  defdelegate user_today_stats(user_id, params \\ [], config \\ %Config{}), to: Account, as: :get_user_today_stats
  defdelegate brands_list(params \\ [], config \\ %Config{}), to: Account, as: :list_brands
  defdelegate brand_get(id, params \\ [], config \\ %Config{}), to: Account, as: :get_brand
  defdelegate profile_get(params \\ [], config \\ %Config{}), to: Account, as: :get_profile
  defdelegate profile_today_stats(params \\ [], config \\ %Config{}), to: Account, as: :get_profile_today_stats
  defdelegate sip_token_create(params \\ %{}, config \\ %Config{}), to: Account, as: :create_sip_token
  defdelegate push_token_create(params \\ %{}, config \\ %Config{}), to: Account, as: :create_push_token
  defdelegate push_token_delete(params \\ [], config \\ %Config{}), to: Account, as: :delete_push_token
  defdelegate mobile_device_create(params \\ %{}, config \\ %Config{}), to: Account, as: :create_mobile_device
  defdelegate mobile_device_update(device_id, params \\ %{}, config \\ %Config{}), to: Account, as: :update_mobile_device
  defdelegate mobile_device_delete(device_id, params \\ [], config \\ %Config{}), to: Account, as: :delete_mobile_device
  defdelegate app_installation_settings_update(installation_uuid, params \\ %{}, config \\ %Config{}), to: Account, as: :update_app_installation_settings

  # Activities
  defdelegate activity_create(params \\ %{}, config \\ %Config{}), to: Activities, as: :create
  defdelegate activity_types_list(params \\ [], config \\ %Config{}), to: Activities, as: :list_types
  defdelegate my_activities_list(params \\ [], config \\ %Config{}), to: Activities, as: :list_my_activities
  defdelegate my_activities_last_seen_get(params \\ [], config \\ %Config{}), to: Activities, as: :get_my_activities_last_seen
  defdelegate my_activities_last_seen_update(params \\ %{}, config \\ %Config{}), to: Activities, as: :update_my_activities_last_seen
  defdelegate contact_activities_list(contact_id, params \\ [], config \\ %Config{}), to: Activities, as: :list_contact_activities
  defdelegate company_activities_list(company_id, params \\ [], config \\ %Config{}), to: Activities, as: :list_company_activities
  defdelegate deal_activities_list(deal_id, params \\ [], config \\ %Config{}), to: Activities, as: :list_deal_activities
  defdelegate attribution_create(params \\ %{}, config \\ %Config{}), to: Activities, as: :create_attribution

  # ContactCentre
  defdelegate contacts_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_contacts
  defdelegate contact_create(params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact
  defdelegate contact_get(id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :get_contact
  defdelegate contact_update(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :update_contact
  defdelegate contact_replace(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :replace_contact
  defdelegate contact_assign(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :assign_contact
  defdelegate contact_get_by_external_id(external_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :get_contact_by_external_id
  defdelegate contact_custom_fields_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_contact_custom_fields
  defdelegate contact_consents_list(contact_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_contact_consents
  defdelegate contact_consent_create(contact_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact_consent
  defdelegate contact_tags_list(contact_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_contact_tags
  defdelegate contact_tags_create(contact_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact_tags
  defdelegate contact_tag_delete(contact_id, id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_contact_tag
  defdelegate contact_comments_list(contact_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_contact_comments
  defdelegate contact_comment_create(contact_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact_comment
  defdelegate contact_phones_create(contact_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact_phones
  defdelegate contact_phone_delete(contact_id, number, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_contact_phone
  defdelegate contact_emails_create(contact_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_contact_emails
  defdelegate contact_email_delete(contact_id, email, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_contact_email
  defdelegate companies_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_companies
  defdelegate company_create(params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_company
  defdelegate company_get(id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :get_company
  defdelegate company_update(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :update_company
  defdelegate company_replace(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :replace_company
  defdelegate company_assign(id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :assign_company
  defdelegate company_get_by_external_id(external_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :get_company_by_external_id
  defdelegate company_custom_fields_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_company_custom_fields
  defdelegate company_tags_list(company_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_company_tags
  defdelegate company_tags_create(company_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_company_tags
  defdelegate company_tag_delete(company_id, id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_company_tag
  defdelegate company_comments_list(company_id, params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_company_comments
  defdelegate company_comment_create(company_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_company_comment
  defdelegate company_phones_create(company_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_company_phones
  defdelegate company_phone_delete(company_id, number, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_company_phone
  defdelegate company_emails_create(company_id, params \\ %{}, config \\ %Config{}), to: ContactCentre, as: :create_company_emails
  defdelegate company_email_delete(company_id, email, params \\ [], config \\ %Config{}), to: ContactCentre, as: :delete_company_email
  defdelegate lookup_by_phone(params \\ [], config \\ %Config{}), to: ContactCentre
  defdelegate lookup_by_email(params \\ [], config \\ %Config{}), to: ContactCentre
  defdelegate lookup_by_linkedin(params \\ [], config \\ %Config{}), to: ContactCentre
  defdelegate lookup_by_website(params \\ [], config \\ %Config{}), to: ContactCentre
  defdelegate sources_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_sources
  defdelegate sectors_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_sectors
  defdelegate life_cycles_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_life_cycles
  defdelegate employee_sizes_list(params \\ [], config \\ %Config{}), to: ContactCentre, as: :list_employee_sizes
  defdelegate contact_center_attributes_get(params \\ [], config \\ %Config{}), to: ContactCentre, as: :get_attributes

  # Feedback
  defdelegate ideas_list(params \\ [], config \\ %Config{}), to: Feedback, as: :list_ideas
  defdelegate idea_create(params \\ %{}, config \\ %Config{}), to: Feedback, as: :create_idea
  defdelegate idea_get(id, params \\ [], config \\ %Config{}), to: Feedback, as: :get_idea
  defdelegate idea_update(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :update_idea
  defdelegate idea_vote(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :vote_idea
  defdelegate idea_comment_create(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :create_idea_comment
  defdelegate idea_status_set(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :set_idea_status
  defdelegate idea_merge(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :merge_idea
  defdelegate idea_ticket_link(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :link_idea_ticket
  defdelegate idea_ticket_unlink(id, ticket_id, params \\ [], config \\ %Config{}), to: Feedback, as: :unlink_idea_ticket
  defdelegate idea_announcements_list(params \\ [], config \\ %Config{}), to: Feedback, as: :list_idea_announcements
  defdelegate idea_announcement_create(params \\ %{}, config \\ %Config{}), to: Feedback, as: :create_idea_announcement
  defdelegate idea_announcement_publish(id, params \\ %{}, config \\ %Config{}), to: Feedback, as: :publish_idea_announcement

  # Inbox
  defdelegate inboxes_list(params \\ [], config \\ %Config{}), to: Inbox, as: :list_inboxes
  defdelegate inbox_get(id, params \\ [], config \\ %Config{}), to: Inbox, as: :get_inbox
  defdelegate inbox_update(id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :update_inbox
  defdelegate inbox_replace(id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :replace_inbox
  defdelegate inbox_template_message_send(inbox_id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :send_template_message
  defdelegate inbox_template_message_get(inbox_id, id, params \\ [], config \\ %Config{}), to: Inbox, as: :get_template_message
  defdelegate conversations_list(params \\ [], config \\ %Config{}), to: Inbox, as: :list_conversations
  defdelegate conversation_get(id, params \\ [], config \\ %Config{}), to: Inbox, as: :get_conversation
  defdelegate conversation_update(id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :update_conversation
  defdelegate conversation_replace(id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :replace_conversation
  defdelegate conversation_messages_list(conversation_id, params \\ [], config \\ %Config{}), to: Inbox, as: :list_conversation_messages
  defdelegate conversation_text_message_send(conversation_id, params \\ %{}, config \\ %Config{}), to: Inbox, as: :send_text_message

  # KnowledgeBase
  defdelegate kb_contents_list(params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_contents
  defdelegate kb_content_get(id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :get_content
  defdelegate kb_categories_list(content_id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_categories
  defdelegate kb_category_create(content_id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :create_category
  defdelegate kb_categories_reorder(content_id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :reorder_categories
  defdelegate kb_category_update(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :update_category
  defdelegate kb_category_articles_reorder(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :reorder_category_articles
  defdelegate kb_articles_list(content_id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_articles
  defdelegate kb_article_create(content_id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :create_article
  defdelegate kb_article_upsert_by_key(content_id, external_key, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :upsert_article_by_key
  defdelegate kb_article_text_matches(content_id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :find_article_text_matches
  defdelegate kb_article_get(id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :get_article
  defdelegate kb_article_update(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :update_article
  defdelegate kb_article_publish(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :publish_article
  defdelegate kb_article_working_copy_get(id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :get_article_working_copy
  defdelegate kb_article_working_copy_update(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :update_article_working_copy
  defdelegate kb_article_working_copy_delete(id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :delete_article_working_copy
  defdelegate kb_article_submit(id, params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :submit_article
  defdelegate kb_article_withdraw_submission(id, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :withdraw_article_submission
  defdelegate media_list(params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_media
  defdelegate media_upload(params \\ %{}, config \\ %Config{}), to: KnowledgeBase, as: :upload_media
  defdelegate media_get(uuid, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :get_media
  defdelegate media_usages_list(uuid, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_media_usages
  defdelegate procedures_list(params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :list_procedures
  defdelegate procedure_get(uuid, params \\ [], config \\ %Config{}), to: KnowledgeBase, as: :get_procedure

  # PhoneSystem
  defdelegate calls_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_calls
  defdelegate call_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_call
  defdelegate announcement_call_create(params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_announcement_call
  defdelegate call_cards_list(call_id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_call_cards
  defdelegate call_card_create(call_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_call_card
  defdelegate call_comments_list(call_id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_call_comments
  defdelegate call_comment_create(call_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_call_comment
  defdelegate call_tags_list(call_id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_call_tags
  defdelegate call_tags_create(call_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_call_tags
  defdelegate call_tag_delete(call_id, id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :delete_call_tag
  defdelegate call_disposition_get(call_id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_call_disposition
  defdelegate call_disposition_update(call_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :update_call_disposition
  defdelegate call_deal_get(call_id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_call_deal
  defdelegate call_deal_update(call_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :update_call_deal
  defdelegate dispositions_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_dispositions
  defdelegate extensions_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_extensions
  defdelegate extension_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_extension
  defdelegate extension_call(extension_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :call_extension
  defdelegate user_call(user_id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :call_user
  defdelegate greetings_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_greetings
  defdelegate greeting_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_greeting
  defdelegate numbers_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_numbers
  defdelegate number_offerings_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_number_offerings
  defdelegate number_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_number
  defdelegate teams_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_teams
  defdelegate team_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_team
  defdelegate voicemails_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_voicemails
  defdelegate voicemail_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_voicemail
  defdelegate sip_connections_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_sip_connections
  defdelegate sip_connection_create(params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_sip_connection
  defdelegate sip_connection_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_sip_connection
  defdelegate sip_connection_update(id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :update_sip_connection
  defdelegate sip_connection_reset_password(id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :reset_sip_connection_password
  defdelegate speed_dials_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_speed_dials
  defdelegate speed_dial_create(params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :create_speed_dial
  defdelegate speed_dial_get(id, params \\ [], config \\ %Config{}), to: PhoneSystem, as: :get_speed_dial
  defdelegate speed_dial_update(id, params \\ %{}, config \\ %Config{}), to: PhoneSystem, as: :update_speed_dial
  defdelegate tags_list(params \\ [], config \\ %Config{}), to: PhoneSystem, as: :list_tags

  # Sales
  defdelegate deals_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_deals
  defdelegate deal_create(params \\ %{}, config \\ %Config{}), to: Sales, as: :create_deal
  defdelegate deal_custom_fields_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_deal_custom_fields
  defdelegate deal_get(id, params \\ [], config \\ %Config{}), to: Sales, as: :get_deal
  defdelegate deal_update(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :update_deal
  defdelegate deal_comments_list(deal_id, params \\ [], config \\ %Config{}), to: Sales, as: :list_deal_comments
  defdelegate deal_comment_create(deal_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :create_deal_comment
  defdelegate deal_stage_set(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :set_deal_stage
  defdelegate deal_mark_won(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :mark_deal_won
  defdelegate deal_mark_lost(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :mark_deal_lost
  defdelegate deal_reopen(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :reopen_deal
  defdelegate deal_line_items_set(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :set_deal_line_items
  defdelegate deal_line_item_end_early(id, line_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :end_deal_line_item_early
  defdelegate deal_line_item_end_early_cancel(id, line_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :cancel_deal_line_item_early_end
  defdelegate deal_end(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :end_deal
  defdelegate deal_end_update(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :update_deal_end
  defdelegate deal_end_remove(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :remove_deal_end
  defdelegate deal_payment_terms_set(deal_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :set_deal_payment_terms
  defdelegate deal_automatic_actions_set(deal_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :set_deal_automatic_actions
  defdelegate deal_payments_list(deal_id, params \\ [], config \\ %Config{}), to: Sales, as: :list_deal_payments
  defdelegate deal_payment_create(deal_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :create_deal_payment
  defdelegate deal_payment_refund(deal_id, id, params \\ %{}, config \\ %Config{}), to: Sales, as: :refund_deal_payment
  defdelegate deal_payment_refund_decide(deal_id, payment_id, id, params \\ %{}, config \\ %Config{}), to: Sales, as: :decide_deal_payment_refund
  defdelegate deal_payment_void(deal_id, id, params \\ %{}, config \\ %Config{}), to: Sales, as: :void_deal_payment
  defdelegate deal_payment_schedule_list(deal_id, params \\ [], config \\ %Config{}), to: Sales, as: :list_deal_payment_schedule
  defdelegate deal_payment_schedule_update(deal_id, id, params \\ %{}, config \\ %Config{}), to: Sales, as: :update_deal_payment_schedule
  defdelegate deal_payment_schedule_fulfill(deal_id, id, params \\ %{}, config \\ %Config{}), to: Sales, as: :fulfill_deal_payment_schedule
  defdelegate deal_payment_schedule_prior_answer_set(deal_id, params \\ %{}, config \\ %Config{}), to: Sales, as: :set_deal_payment_schedule_prior_answer
  defdelegate payments_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_payments
  defdelegate payment_fulfill(id, params \\ %{}, config \\ %Config{}), to: Sales, as: :fulfill_payment
  defdelegate pipelines_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_pipelines
  defdelegate products_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_products
  defdelegate product_get(id, params \\ [], config \\ %Config{}), to: Sales, as: :get_product
  defdelegate product_categories_list(params \\ [], config \\ %Config{}), to: Sales, as: :list_product_categories
  defdelegate customer_portal_session_create(params \\ %{}, config \\ %Config{}), to: Sales, as: :create_customer_portal_session

  # Task
  defdelegate task_update(id, params \\ %{}, config \\ %Config{}), to: Task, as: :update
  defdelegate task_replace(id, params \\ %{}, config \\ %Config{}), to: Task, as: :replace
  defdelegate task_tags_list(task_id, params \\ [], config \\ %Config{}), to: Task, as: :list_tags
  defdelegate task_tags_create(task_id, params \\ %{}, config \\ %Config{}), to: Task, as: :create_tags
  defdelegate task_tag_delete(task_id, id, params \\ [], config \\ %Config{}), to: Task, as: :delete_tag
  defdelegate task_comments_list(task_id, params \\ [], config \\ %Config{}), to: Task, as: :list_comments
  defdelegate task_comment_create(task_id, params \\ %{}, config \\ %Config{}), to: Task, as: :create_comment

  # Webhooks
  defdelegate webhooks_list(params \\ [], config \\ %Config{}), to: Webhooks, as: :list_webhooks
  defdelegate webhook_create(params \\ %{}, config \\ %Config{}), to: Webhooks, as: :create_webhook
  defdelegate webhook_get(id, params \\ [], config \\ %Config{}), to: Webhooks, as: :get_webhook
  defdelegate webhook_update(id, params \\ %{}, config \\ %Config{}), to: Webhooks, as: :update_webhook
  defdelegate webhook_delete(id, params \\ [], config \\ %Config{}), to: Webhooks, as: :delete_webhook
  defdelegate webhook_rotate_secret(webhook_id, params \\ %{}, config \\ %Config{}), to: Webhooks, as: :rotate_webhook_secret
  defdelegate webhook_test(webhook_id, params \\ %{}, config \\ %Config{}), to: Webhooks, as: :test_webhook
  defdelegate webhook_deliveries_list(webhook_id, params \\ [], config \\ %Config{}), to: Webhooks, as: :list_webhook_deliveries
  defdelegate webhook_delivery_get(webhook_id, delivery_id, params \\ [], config \\ %Config{}), to: Webhooks, as: :get_webhook_delivery
  defdelegate webhook_delivery_resend(webhook_id, delivery_id, params \\ %{}, config \\ %Config{}), to: Webhooks, as: :resend_webhook_delivery
  defdelegate webhook_deliveries_resend_failed(webhook_id, params \\ %{}, config \\ %Config{}), to: Webhooks, as: :resend_failed_webhook_deliveries
  defdelegate webhook_event_types_list(params \\ [], config \\ %Config{}), to: Webhooks, as: :list_webhook_event_types
end
