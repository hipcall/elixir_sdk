defmodule HipcallSdk.KnowledgeBase do
  @moduledoc """
  Knowledge base, media library, and process management (procedures) endpoints.
  """

  alias HipcallSdk.Config
  alias HipcallSdk.HTTP

  @doc """
  List knowledge bases

  `GET /api/v3/contents`
  """
  @spec list_contents(keyword() | map(), struct()) :: HTTP.response()
  def list_contents(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contents", [params: params], config)
  end

  @doc """
  Get a knowledge base

  `GET /api/v3/contents/{id}`
  """
  @spec get_content(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_content(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contents/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  List knowledge base categories

  `GET /api/v3/contents/{content_id}/categories`
  """
  @spec list_categories(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_categories(content_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contents/#{HTTP.encode_path_segment(content_id)}/categories", [params: params], config)
  end

  @doc """
  Create a knowledge base category

  `POST /api/v3/contents/{content_id}/categories`
  """
  @spec create_category(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_category(content_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contents/#{HTTP.encode_path_segment(content_id)}/categories", [body: params], config)
  end

  @doc """
  Reorder knowledge base categories

  `PUT /api/v3/contents/{content_id}/categories/order`
  """
  @spec reorder_categories(term(), map() | keyword(), struct()) :: HTTP.response()
  def reorder_categories(content_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "contents/#{HTTP.encode_path_segment(content_id)}/categories/order", [body: params], config)
  end

  @doc """
  Update a knowledge base category

  `PATCH /api/v3/categories/{id}`
  """
  @spec update_category(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_category(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "categories/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Reorder a category's articles

  `PUT /api/v3/categories/{id}/articles/order`
  """
  @spec reorder_category_articles(term(), map() | keyword(), struct()) :: HTTP.response()
  def reorder_category_articles(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "categories/#{HTTP.encode_path_segment(id)}/articles/order", [body: params], config)
  end

  @doc """
  List knowledge base articles

  `GET /api/v3/contents/{content_id}/articles`
  """
  @spec list_articles(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_articles(content_id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "contents/#{HTTP.encode_path_segment(content_id)}/articles", [params: params], config)
  end

  @doc """
  Create a knowledge base article

  `POST /api/v3/contents/{content_id}/articles`
  """
  @spec create_article(term(), map() | keyword(), struct()) :: HTTP.response()
  def create_article(content_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contents/#{HTTP.encode_path_segment(content_id)}/articles", [body: params], config)
  end

  @doc """
  Create or update a knowledge base article by key

  `PUT /api/v3/contents/{content_id}/articles/by-key/{external_key}`
  """
  @spec upsert_article_by_key(term(), term(), map() | keyword(), struct()) :: HTTP.response()
  def upsert_article_by_key(content_id, external_key, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "contents/#{HTTP.encode_path_segment(content_id)}/articles/by-key/#{HTTP.encode_path_segment(external_key)}", [body: params], config)
  end

  @doc """
  List articles that contain interface texts

  `POST /api/v3/contents/{content_id}/articles/text-matches`
  """
  @spec find_article_text_matches(term(), map() | keyword(), struct()) :: HTTP.response()
  def find_article_text_matches(content_id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "contents/#{HTTP.encode_path_segment(content_id)}/articles/text-matches", [body: params], config)
  end

  @doc """
  Get a knowledge base article

  `GET /api/v3/articles/{id}`
  """
  @spec get_article(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_article(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "articles/#{HTTP.encode_path_segment(id)}", [params: params], config)
  end

  @doc """
  Update a knowledge base article

  `PATCH /api/v3/articles/{id}`
  """
  @spec update_article(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_article(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:patch, "articles/#{HTTP.encode_path_segment(id)}", [body: params], config)
  end

  @doc """
  Publish a knowledge base article

  `POST /api/v3/articles/{id}/publish`
  """
  @spec publish_article(term(), map() | keyword(), struct()) :: HTTP.response()
  def publish_article(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "articles/#{HTTP.encode_path_segment(id)}/publish", [body: params], config)
  end

  @doc """
  Get an article's working copy

  `GET /api/v3/articles/{id}/working-copy`
  """
  @spec get_article_working_copy(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_article_working_copy(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "articles/#{HTTP.encode_path_segment(id)}/working-copy", [params: params], config)
  end

  @doc """
  Update an article's working copy

  `PUT /api/v3/articles/{id}/working-copy`
  """
  @spec update_article_working_copy(term(), map() | keyword(), struct()) :: HTTP.response()
  def update_article_working_copy(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:put, "articles/#{HTTP.encode_path_segment(id)}/working-copy", [body: params], config)
  end

  @doc """
  Discard an article's working copy

  `DELETE /api/v3/articles/{id}/working-copy`
  """
  @spec delete_article_working_copy(term(), keyword() | map(), struct()) :: HTTP.response()
  def delete_article_working_copy(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "articles/#{HTTP.encode_path_segment(id)}/working-copy", [params: params], config)
  end

  @doc """
  Submit an article for review

  `POST /api/v3/articles/{id}/submit`
  """
  @spec submit_article(term(), map() | keyword(), struct()) :: HTTP.response()
  def submit_article(id, params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "articles/#{HTTP.encode_path_segment(id)}/submit", [body: params], config)
  end

  @doc """
  Withdraw an article's review request

  `DELETE /api/v3/articles/{id}/submit`
  """
  @spec withdraw_article_submission(term(), keyword() | map(), struct()) :: HTTP.response()
  def withdraw_article_submission(id, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:delete, "articles/#{HTTP.encode_path_segment(id)}/submit", [params: params], config)
  end

  @doc """
  List media

  `GET /api/v3/media`
  """
  @spec list_media(keyword() | map(), struct()) :: HTTP.response()
  def list_media(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "media", [params: params], config)
  end

  @doc """
  Upload an image

  `POST /api/v3/media`
  """
  @spec upload_media(map() | keyword(), struct()) :: HTTP.response()
  def upload_media(params \\ %{}, config \\ %Config{}) when is_struct(config) do
    HTTP.request(:post, "media", [body: params], config)
  end

  @doc """
  Get a media file

  `GET /api/v3/media/{uuid}`
  """
  @spec get_media(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_media(uuid, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "media/#{HTTP.encode_path_segment(uuid)}", [params: params], config)
  end

  @doc """
  List media usages

  `GET /api/v3/media/{uuid}/usages`
  """
  @spec list_media_usages(term(), keyword() | map(), struct()) :: HTTP.response()
  def list_media_usages(uuid, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "media/#{HTTP.encode_path_segment(uuid)}/usages", [params: params], config)
  end

  @doc """
  List published procedures

  `GET /api/v3/procedures`
  """
  @spec list_procedures(keyword() | map(), struct()) :: HTTP.response()
  def list_procedures(params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "procedures", [params: params], config)
  end

  @doc """
  Get a published procedure by UUID

  `GET /api/v3/procedures/{uuid}`
  """
  @spec get_procedure(term(), keyword() | map(), struct()) :: HTTP.response()
  def get_procedure(uuid, params \\ [], config \\ %Config{}) when is_struct(config) do
    HTTP.request(:get, "procedures/#{HTTP.encode_path_segment(uuid)}", [params: params], config)
  end
end
