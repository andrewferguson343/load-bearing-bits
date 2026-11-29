defmodule LoadBearingBitsWeb.SourcesLive do
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       page_title: "Sources cited",
       page_description:
         "The books and datasets cited across #{LoadBearingBitsWeb.SEO.site_name()}."
     )}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <article id="sources-page" class="lbb-about">
        <header class="lbb-hero lbb-about-hero">
          <p class="lbb-eyebrow">Sources</p>
          <h1 id="page-heading" class="lbb-hero-title">Sources cited</h1>
          <p class="lbb-hero-lede">The books and datasets referenced across this site's topics.</p>
        </header>

        <section class="lbb-about-section">
          <%!-- TODO(andrew) Cite the books and datasets each topic uses. --%>
          <ul id="sources-list" class="lbb-work-areas"></ul>
        </section>
      </article>
    </Layouts.app>
    """
  end
end
