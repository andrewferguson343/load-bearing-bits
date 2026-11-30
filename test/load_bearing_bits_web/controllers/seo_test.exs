defmodule LoadBearingBitsWeb.SEOTest do
  use LoadBearingBitsWeb.ConnCase

  import Phoenix.LiveViewTest

  alias LoadBearingBitsWeb.SEO

  defp head(html), do: LazyHTML.from_document(html)

  defp attr(doc, selector, name) do
    doc |> LazyHTML.query(selector) |> LazyHTML.attribute(name) |> List.first()
  end

  defp json_ld(doc) do
    doc
    |> LazyHTML.query(~s(script[type="application/ld+json"]))
    |> LazyHTML.text()
    |> Jason.decode!()
  end

  describe "page metadata" do
    test "home page has description, canonical, Open Graph and WebSite JSON-LD", %{conn: conn} do
      doc = conn |> get(~p"/") |> html_response(200) |> head()

      assert attr(doc, ~s(meta[name="description"]), "content") ==
               SEO.meta_description(SEO.default_description())

      assert attr(doc, ~s(link[rel="canonical"]), "href") =~ ~r{^https?://[^/]+/$}
      assert attr(doc, ~s(meta[property="og:title"]), "content") =~ SEO.site_name()
      assert attr(doc, ~s(link[rel="icon"][type="image/svg+xml"]), "href") =~ "favicon"

      # Share card: absolute URL (crawlers don't resolve relative ones) + large Twitter/X card.
      assert attr(doc, ~s(meta[property="og:image"]), "content") =~
               ~r{^https?://[^/]+/images/og-image.*\.png$}

      assert attr(doc, ~s(meta[name="twitter:card"]), "content") == "summary_large_image"

      site_name = SEO.site_name()
      assert %{"@type" => "WebSite", "name" => ^site_name} = json_ld(doc)
    end

    test "titles use the site name", %{conn: conn} do
      home = conn |> get(~p"/") |> html_response(200) |> head()
      topics = conn |> get(~p"/topics") |> html_response(200) |> head()

      assert home |> LazyHTML.query("title") |> LazyHTML.text() |> String.trim() ==
               SEO.home_title()

      assert topics |> LazyHTML.query("title") |> LazyHTML.text() =~
               "Topics · #{SEO.site_name()}"
    end

    test "lesson page has its own description and LearningResource JSON-LD", %{conn: conn} do
      {:ok, _view, html} = live(conn, ~p"/example-part-one")
      doc = head(html)

      lesson =
        LoadBearingBits.Topics.fetch!(:example).lessons |> Enum.find(&(&1.key == :part_one))

      assert attr(doc, ~s(meta[name="description"]), "content") ==
               SEO.meta_description(lesson.description)

      assert attr(doc, ~s(link[rel="canonical"]), "href") =~ ~r{/example-part-one$}
      assert attr(doc, ~s(meta[property="og:type"]), "content") == "article"
      assert %{"@type" => "LearningResource", "teaches" => "Example Topic"} = json_ld(doc)
    end
  end

  describe "descriptions" do
    test "long descriptions are trimmed at a word boundary for search results" do
      long = String.duplicate("word ", 60)
      trimmed = SEO.meta_description(long)

      assert String.length(trimmed) <= 155
      assert String.ends_with?(trimmed, "word…")
      assert SEO.meta_description("Short and sweet.") == "Short and sweet."
    end

    test "every page's description fits in search results", %{conn: conn} do
      for path <- [~p"/", ~p"/about", ~p"/topics", ~p"/sources", ~p"/example"] do
        html = conn |> get(path) |> html_response(200)
        description = html |> head() |> attr(~s(meta[name="description"]), "content")

        assert String.length(description) <= 155, "#{path}: #{String.length(description)} chars"
      end
    end
  end

  describe "crawler files" do
    test "robots.txt points at the sitemap and hides dev paths", %{conn: conn} do
      body = conn |> get("/robots.txt") |> response(200)

      assert body =~ ~r{Sitemap: https?://[^/]+/sitemap\.xml}
      assert body =~ "Disallow: /dev/"
    end

    test "sitemap lists static pages and public lessons, never upcoming ones", %{conn: conn} do
      conn = get(conn, ~p"/sitemap.xml")
      body = response(conn, 200)

      assert response_content_type(conn, :xml)

      for path <- ~w(/topics /articles /about /sources /example /example-part-one) do
        assert body =~ "#{path}</loc>"
      end

      assert body =~ "/collections/example-collection</loc>"
      # Empty collections stay out of the sitemap.
      refute body =~ "/collections/steel-threads</loc>"
    end
  end
end
