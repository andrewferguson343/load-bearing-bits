defmodule LoadBearingBitsWeb.ContentSecurityPolicyTest do
  use LoadBearingBitsWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  defp csp(conn), do: conn |> get_resp_header("content-security-policy") |> List.first()

  test "pages get a CSP that only allows same-origin and nonced scripts", %{conn: conn} do
    conn = get(conn, ~p"/")
    header = csp(conn)

    assert header =~ "default-src 'self'"
    assert header =~ "object-src 'none'"
    assert header =~ "frame-ancestors 'none'"
    assert header =~ ~r/script-src 'self' 'nonce-[A-Za-z0-9+\/]{16,}'/
    assert conn.assigns.csp_nonce
  end

  test "the nonce is different on every request", %{conn: conn} do
    first = conn |> get(~p"/") |> csp()
    second = build_conn() |> get(~p"/") |> csp()

    refute first == second
  end

  test "LiveView pages get the CSP and still mount", %{conn: conn} do
    conn = get(conn, ~p"/example-part-one")

    assert csp(conn) =~ "'nonce-#{conn.assigns.csp_nonce}'"
    assert {:ok, _view, _html} = live(conn)
  end

  test "the site is dark-only, with no theme switcher", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200) |> LazyHTML.from_document()

    assert html |> LazyHTML.query("html[data-theme=dark]") |> Enum.count() == 1
    assert html |> LazyHTML.query("[data-phx-theme]") |> Enum.empty?()
  end
end
