defmodule LoadBearingBitsWeb.WhichVirusRabinKarpLive do
  @moduledoc "Article: Which Virus Is This?, lesson 02 (the algorithm)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Which Virus Is This?: Rabin-Karp")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:which_virus} active_lesson={:rabin_karp} />
        <div class="lbb-prose">
          <h1 id="page-heading">Rabin-Karp</h1>

          <%!-- TODO(andrew) Explain the algorithm, with your Elixir implementation.
            Put the implementation in lib/load_bearing_bits/ and show it here in a
            <pre><code phx-no-curly-interpolation> block. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
