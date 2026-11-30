defmodule LoadBearingBitsWeb.TagsTest do
  use LoadBearingBitsWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  alias LoadBearingBits.{Tags, Topics}

  defp doc(conn, path), do: conn |> get(path) |> html_response(200) |> LazyHTML.from_document()
  defp has?(doc, selector), do: doc |> LazyHTML.query(selector) |> Enum.any?()

  describe "registry" do
    test "every topic's tags exist in the Tags registry" do
      known = MapSet.new(Tags.ids())

      for topic <- Topics.all(), tag <- topic.tags do
        assert tag in known, "#{topic.id} has unknown tag #{inspect(tag)}"
      end
    end

    test "tag slugs are unique" do
      slugs = Enum.map(Tags.all(), & &1.slug)
      assert slugs == Enum.uniq(slugs)
    end

    test "used_tags/0 only counts public topics" do
      for tag <- Topics.used_tags() do
        assert Topics.with_tag(tag.id) != []
      end
    end
  end

  describe "GET /tags/:slug" do
    test "lists the public topics with that tag", %{conn: conn} do
      page = doc(conn, ~p"/tags/example-subject")

      assert has?(page, "#tag-page-example-subject")
      assert has?(page, "#topic-example")
    end

    test "404s for an unknown tag", %{conn: conn} do
      assert_error_sent 404, fn -> get(conn, ~p"/tags/not-a-subject") end
    end
  end

  test "the Topics page has a Browse by subject row of tag links", %{conn: conn} do
    page = doc(conn, ~p"/topics")

    assert has?(page, ~s(#browse-by-subject a[href="/tags/example-subject"]))
    assert has?(page, "#topic-example .lbb-tag-chip")
  end

  test "a topic's sidebar links to its subjects", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/example")

    assert has_element?(view, ~s(#topic-tags a[href="/tags/example-subject"]))
  end

  describe "type badges" do
    test "name each kind" do
      alias LoadBearingBitsWeb.Layouts

      assert Layouts.kind_label(:series) == "Article"
      assert Layouts.kind_label(:foundation) == "Foundation"
      assert Layouts.kind_label(:steel_thread) == "Steel Thread"
    end

    test "show on topic cards and in the topic sidebar", %{conn: conn} do
      assert has?(doc(conn, ~p"/topics"), "#topic-example .lbb-type-badge--series")

      {:ok, view, _html} = live(conn, ~p"/example")
      assert has_element?(view, ".lbb-toc .lbb-type-badge--series", "Article")
    end
  end

  test "the sitemap lists tags used by public topics", %{conn: conn} do
    assert conn |> get(~p"/sitemap.xml") |> response(200) =~ "/tags/example-subject</loc>"
  end
end
