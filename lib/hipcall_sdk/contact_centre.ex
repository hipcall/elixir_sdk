defmodule HipcallSdk.ContactCentre do
  @moduledoc """
  Contact centre endpoints: contacts, companies, lookups, vocabularies, custom fields, consents, phones, emails, tags, and comments.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List contacts

  `GET /api/v3/contacts`
  """
  @spec list_contacts(keyword() | map(), struct()) :: HTTP.response()
  def list_contacts(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts", [params: params], config)
  end

  @doc """
  Create a contact

  `POST /api/v3/contacts`
  """
  @spec create_contact(map() | keyword(), struct()) :: HTTP.response()
  def create_contact(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts", [body: params], config)
  end

  @doc """
  Get a contact by ID

  `GET /api/v3/contacts/{id}`
  """
  @spec get_contact(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_contact(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a contact

  `PATCH /api/v3/contacts/{id}`
  """
  @spec update_contact(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_contact(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "contacts/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update a contact (PUT alias)

  `PUT /api/v3/contacts/{id}`
  """
  @spec replace_contact(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace_contact(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "contacts/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Assign a contact to a user

  `PATCH /api/v3/contacts/{id}/assign`
  """
  @spec assign_contact(term(), map() | keyword(), struct()) :: HTTP.response()
  def assign_contact(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "contacts/#{HTTP.encode_path_segment(id)}/assign", [body: params], config)
  end

  @doc """
  Get a contact by external ID

  `GET /api/v3/contacts/by-external-id/{external_id}`
  """
  @spec get_contact_by_external_id(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_contact_by_external_id(external_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/by-external-id/#{HTTP.encode_path_segment(external_id)}", [params: params], config)
  end

  @doc """
  List contact custom field definitions

  `GET /api/v3/contacts/custom-fields`
  """
  @spec list_contact_custom_fields(keyword() | map(), struct()) :: HTTP.response()
  def list_contact_custom_fields(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/custom-fields", [params: params], config)
  end

  @doc """
  List a contact's consent history

  `GET /api/v3/contacts/{contact_id}/consent`
  """
  @spec list_contact_consents(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_contact_consents(contact_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/#{HTTP.encode_path_segment(contact_id)}/consent", [params: params], config)
  end

  @doc """
  Record advertising consent on a contact

  `POST /api/v3/contacts/{contact_id}/consent`
  """
  @spec create_contact_consent(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_contact_consent(contact_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts/#{HTTP.encode_path_segment(contact_id)}/consent", [body: params], config)
  end

  @doc """
  List tags on a contact

  `GET /api/v3/contacts/{contact_id}/tags`
  """
  @spec list_contact_tags(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_contact_tags(contact_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/#{HTTP.encode_path_segment(contact_id)}/tags", [params: params], config)
  end

  @doc """
  Add a tag to a contact

  `POST /api/v3/contacts/{contact_id}/tags`
  """
  @spec create_contact_tags(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_contact_tags(contact_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts/#{HTTP.encode_path_segment(contact_id)}/tags", [body: params], config)
  end

  @doc """
  Remove a tag from a contact

  `DELETE /api/v3/contacts/{contact_id}/tags/{id}`
  """
  @spec delete_contact_tag(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_contact_tag(contact_id, id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "contacts/#{HTTP.encode_path_segment(contact_id)}/tags/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List comments on a contact

  `GET /api/v3/contacts/{contact_id}/comments`
  """
  @spec list_contact_comments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_contact_comments(contact_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contacts/#{HTTP.encode_path_segment(contact_id)}/comments", [params: params], config)
  end

  @doc """
  Add a comment to a contact

  `POST /api/v3/contacts/{contact_id}/comments`
  """
  @spec create_contact_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_contact_comment(contact_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts/#{HTTP.encode_path_segment(contact_id)}/comments", [body: params], config)
  end

  @doc """
  Add phone numbers to a contact

  `POST /api/v3/contacts/{contact_id}/phones`
  """
  @spec create_contact_phones(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_contact_phones(contact_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts/#{HTTP.encode_path_segment(contact_id)}/phones", [body: params], config)
  end

  @doc """
  Remove a phone number from a contact

  `DELETE /api/v3/contacts/{contact_id}/phones/{number}`
  """
  @spec delete_contact_phone(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_contact_phone(contact_id, number, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "contacts/#{HTTP.encode_path_segment(contact_id)}/phones/#{HTTP.encode_path_segment(number)}", [params: params], config)
  end

  @doc """
  Add email addresses to a contact

  `POST /api/v3/contacts/{contact_id}/emails`
  """
  @spec create_contact_emails(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_contact_emails(contact_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contacts/#{HTTP.encode_path_segment(contact_id)}/emails", [body: params], config)
  end

  @doc """
  Remove an email address from a contact

  `DELETE /api/v3/contacts/{contact_id}/emails/{email}`
  """
  @spec delete_contact_email(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_contact_email(contact_id, email, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "contacts/#{HTTP.encode_path_segment(contact_id)}/emails/#{HTTP.encode_path_segment(email)}", [params: params], config)
  end

  @doc """
  List companies

  `GET /api/v3/companies`
  """
  @spec list_companies(keyword() | map(), struct()) :: HTTP.response()
  def list_companies(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies", [params: params], config)
  end

  @doc """
  Create a company

  `POST /api/v3/companies`
  """
  @spec create_company(map() | keyword(), struct()) :: HTTP.response()
  def create_company(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "companies", [body: params], config)
  end

  @doc """
  Get a company by ID

  `GET /api/v3/companies/{id}`
  """
  @spec get_company(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_company(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a company

  `PATCH /api/v3/companies/{id}`
  """
  @spec update_company(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_company(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "companies/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Update a company (PUT alias)

  `PUT /api/v3/companies/{id}`
  """
  @spec replace_company(term(), map() | keyword(), struct()) :: HTTP.response()
  def replace_company(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "companies/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Assign a company to a user

  `PATCH /api/v3/companies/{id}/assign`
  """
  @spec assign_company(term(), map() | keyword(), struct()) :: HTTP.response()
  def assign_company(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "companies/#{HTTP.encode_path_segment(id)}/assign", [body: params], config)
  end

  @doc """
  Get a company by external ID

  `GET /api/v3/companies/by-external-id/{external_id}`
  """
  @spec get_company_by_external_id(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_company_by_external_id(external_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/by-external-id/#{HTTP.encode_path_segment(external_id)}", [params: params], config)
  end

  @doc """
  List company custom field definitions

  `GET /api/v3/companies/custom-fields`
  """
  @spec list_company_custom_fields(keyword() | map(), struct()) :: HTTP.response()
  def list_company_custom_fields(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/custom-fields", [params: params], config)
  end

  @doc """
  List tags on a company

  `GET /api/v3/companies/{company_id}/tags`
  """
  @spec list_company_tags(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_company_tags(company_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/#{HTTP.encode_path_segment(company_id)}/tags", [params: params], config)
  end

  @doc """
  Add a tag to a company

  `POST /api/v3/companies/{company_id}/tags`
  """
  @spec create_company_tags(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_company_tags(company_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "companies/#{HTTP.encode_path_segment(company_id)}/tags", [body: params], config)
  end

  @doc """
  Remove a tag from a company

  `DELETE /api/v3/companies/{company_id}/tags/{id}`
  """
  @spec delete_company_tag(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_company_tag(company_id, id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "companies/#{HTTP.encode_path_segment(company_id)}/tags/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List comments on a company

  `GET /api/v3/companies/{company_id}/comments`
  """
  @spec list_company_comments(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_company_comments(company_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "companies/#{HTTP.encode_path_segment(company_id)}/comments", [params: params], config)
  end

  @doc """
  Add a comment to a company

  `POST /api/v3/companies/{company_id}/comments`
  """
  @spec create_company_comment(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_company_comment(company_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "companies/#{HTTP.encode_path_segment(company_id)}/comments", [body: params], config)
  end

  @doc """
  Add phone numbers to a company

  `POST /api/v3/companies/{company_id}/phones`
  """
  @spec create_company_phones(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_company_phones(company_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "companies/#{HTTP.encode_path_segment(company_id)}/phones", [body: params], config)
  end

  @doc """
  Remove a phone number from a company

  `DELETE /api/v3/companies/{company_id}/phones/{number}`
  """
  @spec delete_company_phone(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_company_phone(company_id, number, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "companies/#{HTTP.encode_path_segment(company_id)}/phones/#{HTTP.encode_path_segment(number)}", [params: params], config)
  end

  @doc """
  Add email addresses to a company

  `POST /api/v3/companies/{company_id}/emails`
  """
  @spec create_company_emails(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_company_emails(company_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "companies/#{HTTP.encode_path_segment(company_id)}/emails", [body: params], config)
  end

  @doc """
  Remove an email address from a company

  `DELETE /api/v3/companies/{company_id}/emails/{email}`
  """
  @spec delete_company_email(term(), term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_company_email(company_id, email, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "companies/#{HTTP.encode_path_segment(company_id)}/emails/#{HTTP.encode_path_segment(email)}", [params: params], config)
  end

  @doc """
  Look up a record by phone number

  `GET /api/v3/lookup/by_phone`
  """
  @spec lookup_by_phone(keyword() | map(), struct()) :: HTTP.response()
  def lookup_by_phone(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "lookup/by_phone", [params: params], config)
  end

  @doc """
  Look up a record by email address

  `GET /api/v3/lookup/by_email`
  """
  @spec lookup_by_email(keyword() | map(), struct()) :: HTTP.response()
  def lookup_by_email(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "lookup/by_email", [params: params], config)
  end

  @doc """
  Look up a record by LinkedIn address

  `GET /api/v3/lookup/by_linkedin`
  """
  @spec lookup_by_linkedin(keyword() | map(), struct()) :: HTTP.response()
  def lookup_by_linkedin(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "lookup/by_linkedin", [params: params], config)
  end

  @doc """
  Look up a company by website address

  `GET /api/v3/lookup/by_website`
  """
  @spec lookup_by_website(keyword() | map(), struct()) :: HTTP.response()
  def lookup_by_website(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "lookup/by_website", [params: params], config)
  end

  @doc """
  List traction channel values

  `GET /api/v3/sources`
  """
  @spec list_sources(keyword() | map(), struct()) :: HTTP.response()
  def list_sources(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "sources", [params: params], config)
  end

  @doc """
  List sector values

  `GET /api/v3/sectors`
  """
  @spec list_sectors(keyword() | map(), struct()) :: HTTP.response()
  def list_sectors(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "sectors", [params: params], config)
  end

  @doc """
  List contact life cycle values

  `GET /api/v3/life-cycles`
  """
  @spec list_life_cycles(keyword() | map(), struct()) :: HTTP.response()
  def list_life_cycles(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "life-cycles", [params: params], config)
  end

  @doc """
  List employee-size bands

  `GET /api/v3/employee-sizes`
  """
  @spec list_employee_sizes(keyword() | map(), struct()) :: HTTP.response()
  def list_employee_sizes(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "employee-sizes", [params: params], config)
  end

  @doc """
  List all contact-centre attributes in one call

  `GET /api/v3/contact-center/attributes`
  """
  @spec get_attributes(keyword() | map(), struct()) :: HTTP.response()
  def get_attributes(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contact-center/attributes", [params: params], config)
  end
end
