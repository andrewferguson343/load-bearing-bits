defmodule LoadBearingBitsWeb.PageController do
  use LoadBearingBitsWeb, :controller

  alias LoadBearingBits.{Collections, Tags, Topics}
  alias LoadBearingBitsWeb.SEO

  def home(conn, _params) do
    render(conn, :home,
      featured: Topics.featured(),
      recent: Topics.recent(5),
      collections: Enum.map(Collections.grid(), &collection_card/1),
      foundations_collection: Collections.fetch!(:foundations),
      # Registry order is the suggested reading order.
      foundations: Topics.in_collection(:foundations) |> Enum.take(4),
      steel_threads_collection: Collections.fetch!(:steel_threads),
      steel_threads: Topics.by_kind(:steel_thread) |> Enum.take(4),
      today: Date.utc_today(),
      # Dev builds show reminders where empty sections are hidden on the live site.
      dev_routes?: Application.get_env(:load_bearing_bits, :dev_routes, false)
    )
  end

  def about(conn, _params) do
    render(conn, :about,
      page_title: "About",
      # Copied from Load Bearing Math with the site name swapped.
      page_description:
        "Andrew Ferguson, the software engineer behind Load Bearing Bits, on the math that systems quietly depend on and how he works and teaches.",
      json_ld: LoadBearingBitsWeb.SEO.person_json_ld()
    )
  end

  def topics(conn, _params) do
    visible = Topics.visible()

    render(conn, :topics,
      groups: grouped_by_collection(visible),
      ungrouped: Enum.filter(visible, &is_nil(&1.collection)),
      kinds: Topics.used_kinds(),
      tags: Topics.used_tags(),
      page_title: "Topics",
      page_description: "Every #{SEO.site_name()} topic in one place."
    )
  end

  # The Articles type page: every visible multi-part topic, grouped like the Topics page.
  # Foundations and Steel Threads are listed by their collection pages instead.
  def articles(conn, _params) do
    articles = Enum.filter(Topics.visible(), &(&1.kind == :series))

    render(conn, :articles,
      groups: grouped_by_collection(articles),
      ungrouped: Enum.filter(articles, &is_nil(&1.collection)),
      kinds: Topics.used_kinds(),
      tags: Topics.used_tags(),
      page_title: "Articles",
      page_description: "Every #{SEO.site_name()} article, grouped by collection."
    )
  end

  # {collection, topics} pairs in collection order, skipping collections with nothing to show.
  defp grouped_by_collection(topics) do
    for collection <- Collections.all(),
        in_collection = Enum.filter(topics, &(&1.collection == collection.id)),
        in_collection != [],
        do: {collection, in_collection}
  end

  def tag(conn, %{"slug" => slug}) do
    tag = Tags.get_by_slug(slug) || raise LoadBearingBitsWeb.NotFoundError

    render(conn, :tag,
      tag: tag,
      topics: Topics.with_tag(tag.id),
      other_tags: Enum.reject(Topics.used_tags(), &(&1.id == tag.id)),
      page_title: tag.label,
      page_description: "Every #{SEO.site_name()} topic that uses #{tag.label}."
    )
  end

  def collection(conn, %{"slug" => slug}) do
    collection = Collections.get_by_slug(slug) || raise LoadBearingBitsWeb.NotFoundError

    kind = Enum.find(Topics.kinds(), &(&1[:collection] == collection.id))

    render(conn, :collection,
      collection: collection,
      topics: Topics.in_collection(collection.id),
      kinds: Topics.used_kinds(),
      active_kind: kind && kind.id,
      upcoming: Topics.upcoming_count(collection.id),
      page_title: collection.name,
      page_description: "#{collection.description} From #{SEO.site_name()}."
    )
  end

  defp collection_card(collection) do
    %{
      collection: collection,
      count: length(Topics.in_collection(collection.id)),
      upcoming: Topics.upcoming_count(collection.id)
    }
  end
end
