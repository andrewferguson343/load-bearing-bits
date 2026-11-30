defmodule LoadBearingBitsWeb.OutbreakTreePrimsAlgorithmLive do
  @moduledoc "Article: Tracing an Outbreak with a Tree, lesson 01 (the algorithm)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Tracing an Outbreak with a Tree: Prim's Algorithm")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:outbreak_tree} active_lesson={:prims_algorithm} />
        <div class="lbb-prose">
          <h1 id="page-heading">Prim's Algorithm</h1>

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
