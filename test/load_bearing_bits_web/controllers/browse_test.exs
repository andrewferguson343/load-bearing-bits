defmodule LoadBearingBitsWeb.BrowseTest do
  use LoadBearingBitsWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  alias LoadBearingBits.Topics

  defp doc(conn, path), do: conn |> get(path) |> html_response(200) |> LazyHTML.from_document()
  defp has?(doc, selector), do: doc |> LazyHTML.query(selector) |> Enum.any?()

  describe "browse by type" do
    test "the Topics page has a type switcher with All active and a segment per used kind",
         %{conn: conn} do
      page = doc(conn, ~p"/topics")

      assert has?(page, ~s(#browse-by-type a[href="/topics"][aria-current="page"]))
      assert has?(page, ~s|#browse-by-type a[href="/articles"]:not([aria-current])|)

      assert has?(page, ~s(#browse-by-type a[href="/collections/foundations"])) ==
               (Topics.by_kind(:foundation) != [])

      assert has?(page, ~s(#browse-by-type a[href="/collections/steel-threads"])) ==
               (Topics.by_kind(:steel_thread) != [])
    end

    test "the Articles page shows the same switcher with Articles active", %{conn: conn} do
      page = doc(conn, ~p"/articles")

      assert has?(page, ~s(#browse-by-type a[href="/articles"][aria-current="page"]))
      assert has?(page, ~s|#browse-by-type a[href="/topics"]:not([aria-current])|)
    end

    test "themed collection pages don't show the switcher", %{conn: conn} do
      refute has?(doc(conn, ~p"/collections/example-collection"), "#browse-by-type")
    end

    test "kinds/0 names every kind a topic can have" do
      kind_ids = Enum.map(Topics.kinds(), & &1.id)
      for topic <- Topics.all(), do: assert(topic.kind in kind_ids, "#{topic.id}")
    end
  end

  describe "GET /articles" do
    test "lists public articles grouped by collection, never other kinds", %{conn: conn} do
      page = doc(conn, ~p"/articles")

      assert has?(page, "#articles-page")
      assert has?(page, "#articles-example-collection #topic-example")

      for topic <- Topics.all(), topic.kind != :series do
        refute has?(page, "#topic-#{topic.id}"), "#{topic.id} is not an article"
      end
    end
  end

  describe "topic pages" do
    test "the sidebar lists published lessons and marks upcoming ones as Soon", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/example-part-one")

      assert has_element?(view, ~s(.lbb-toc a[href="/example"]))
      assert has_element?(view, ~s(.lbb-toc a.lbb-toc-item--active[href="/example-part-one"]))
      assert has_element?(view, ".lbb-toc .lbb-toc-item--upcoming", "Part Two")
    end

    test "the chart hook is wired up", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/example-part-one")
      assert has_element?(view, ~s(#example-chart[phx-hook="PlotlyChart"]))
    end
  end
end
