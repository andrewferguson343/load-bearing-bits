defmodule LoadBearingBitsWeb.ErrorHTML do
  @moduledoc """
  Error pages for HTML requests, invoked by the endpoint (see `render_errors` in config/config.exs).

  404 and 500 get branded pages. They are complete HTML documents that only load the
  site stylesheet: no root layout, no LiveView, no JavaScript and no database access,
  so the 500 page can still render when whatever broke is part of the normal page stack.
  The site is dark-only (`data-theme="dark"`), like the root layout.

  Preview them in dev at /dev/errors/404 and /dev/errors/500 (dev shows the debug
  page for real errors).
  """
  use LoadBearingBitsWeb, :html

  def render("404.html", assigns) do
    ~H"""
    <.error_page
      code="404"
      title="Page not found"
      message="Nothing lives at this address. The link might be old, or the page may have moved while I was rearranging things."
    />
    """
  end

  def render("500.html", assigns) do
    ~H"""
    <.error_page
      code="500"
      title="Something went wrong"
      message="That one's on me, not you. The error has been logged; try again in a moment, or head back home."
    />
    """
  end

  # Any other status (e.g. 400, 403) keeps the plain-text default, e.g. "Bad Request".
  def render(template, _assigns) do
    Phoenix.Controller.status_message_from_template(template)
  end

  attr :code, :string, required: true
  attr :title, :string, required: true
  attr :message, :string, required: true

  defp error_page(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang="en" data-theme="dark">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="robots" content="noindex" />
        <title>{@title} · {LoadBearingBitsWeb.SEO.site_name()}</title>
        <link rel="icon" href={~p"/images/favicon.svg"} type="image/svg+xml" />
        <link rel="stylesheet" href={~p"/assets/css/app.css"} />
      </head>
      <body>
        <header class="lbb-header">
          <div class="lbb-header-inner">
            <a href="/" class="lbb-brand">
              <div class="lbb-brand-text">
                <span class="lbb-brand-name">{LoadBearingBitsWeb.SEO.site_name()}</span>
              </div>
            </a>
          </div>
        </header>

        <main class="lbb-main">
          <section class="lbb-hero lbb-error" id={"error-#{@code}"}>
            <p class="lbb-eyebrow lbb-error-code">Error {@code}</p>
            <h1 class="lbb-hero-title">{@title}</h1>
            <p class="lbb-hero-lede">{@message}</p>
            <nav class="lbb-error-actions" aria-label="Where to next">
              <a href="/" class="lbb-error-button lbb-error-button--primary">Back to home</a>
              <a href="/topics" class="lbb-error-button">Browse all topics</a>
            </nav>
          </section>
        </main>
      </body>
    </html>
    """
  end
end
