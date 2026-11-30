defmodule LoadBearingBitsWeb.PageControllerTest do
  use LoadBearingBitsWeb.ConnCase

  alias LoadBearingBits.{Collections, Topics}

  defp doc(conn, path), do: conn |> get(path) |> html_response(200) |> LazyHTML.from_document()
  defp has?(doc, selector), do: doc |> LazyHTML.query(selector) |> Enum.any?()

  describe "landing page" do
    test "renders every section", %{conn: conn} do
      page = doc(conn, ~p"/")

      for id <- ~w(landing-hero landing-featured landing-recent landing-collections site-footer) do
        assert has?(page, "##{id}"), "missing ##{id}"
      end
    end

    test "features the featured topic and links the hero button to it", %{conn: conn} do
      page = doc(conn, ~p"/")
      featured = Topics.featured()

      assert has?(page, "#featured-#{featured.id}")
      assert has?(page, ~s(#hero-start[href="#{Topics.entry_path(featured)}"]))
      assert has?(page, ~s(#hero-browse[href="/topics"]))
    end

    test "lists visible topics as recently posted", %{conn: conn} do
      page = doc(conn, ~p"/")

      for topic <- Topics.visible() do
        assert has?(page, "#recent-#{topic.id}")
      end
    end

    test "shows a card per collection, linking to its page", %{conn: conn} do
      page = doc(conn, ~p"/")

      for collection <- Collections.grid() do
        assert has?(
                 page,
                 ~s(#collection-#{collection.slug}[href="/collections/#{collection.slug}"])
               )
      end

      refute has?(page, "#collection-steel-threads")
      refute has?(page, "#collection-foundations")
    end

    test "empty Foundations and Steel Threads sections are hidden, not shown as placeholders",
         %{conn: conn} do
      page = doc(conn, ~p"/")

      assert has?(page, "#landing-foundations") == (Topics.in_collection(:foundations) != [])
      assert has?(page, "#landing-steel-threads") == (Topics.by_kind(:steel_thread) != [])
      # The dev-only reminders only render when dev_routes is on (it's off in tests).
      refute has?(page, "#dev-note-foundations")
      refute has?(page, "#dev-note-steel-threads")
    end

    test "every page has the site footer with its links", %{conn: conn} do
      for path <- [~p"/", ~p"/topics", ~p"/articles", ~p"/about", ~p"/work-with-me", ~p"/sources"] do
        page = doc(conn, path)

        for id <- ~w(footer-about footer-work footer-topics footer-sources) do
          assert has?(page, "#site-footer ##{id}"), "#{path} is missing ##{id}"
        end
      end
    end

    test "header and mobile menu link to the about page", %{conn: conn} do
      page = doc(conn, ~p"/")

      assert has?(page, ~s(.lbb-nav a[href="/about"]))
      assert has?(page, ~s(#mobile-nav a[href="/about"]))
    end
  end

  test "GET /about has every section and points to topics first", %{conn: conn} do
    page = doc(conn, ~p"/about")

    for id <- ~w(about-page about-mission about-who about-teaching about-site about-personal) do
      assert has?(page, "##{id}"), "missing ##{id}"
    end

    assert has?(page, ~s(#about-topics[href="/topics"]))
    assert has?(page, ~s(#about-work[href="/work-with-me"]))
  end

  test "GET /sources renders", %{conn: conn} do
    assert has?(doc(conn, ~p"/sources"), "#sources-page")
  end

  describe "topics page" do
    test "groups visible topics by collection", %{conn: conn} do
      page = doc(conn, ~p"/topics")

      for topic <- Topics.visible(), topic.collection do
        collection = Collections.fetch!(topic.collection)
        assert has?(page, "#topics-#{collection.slug} #topic-#{topic.id}")
      end
    end
  end

  describe "collection pages" do
    test "list the collection's visible topics only", %{conn: conn} do
      page = doc(conn, ~p"/collections/example-collection")

      assert has?(page, "#collection-page-example-collection")
      assert has?(page, "#topic-example")
    end

    test "show an empty state when nothing is public yet", %{conn: conn} do
      assert has?(doc(conn, ~p"/collections/steel-threads"), "#collection-empty")
    end

    test "404 for an unknown slug", %{conn: conn} do
      assert_error_sent 404, fn -> get(conn, ~p"/collections/not-a-collection") end
    end
  end
end
