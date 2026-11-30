defmodule LoadBearingBitsWeb.OutbreakTreeTracingAnOutbreakLive do
  @moduledoc "Article: Tracing an Outbreak with a Tree, lesson 02 (the real-world example)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Tracing an Outbreak with a Tree: Tracing an Outbreak")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:outbreak_tree} active_lesson={:tracing_an_outbreak} />
        <div class="lbb-prose">
          <h1 id="page-heading">Tracing an Outbreak</h1>

          <%!-- TODO(andrew) Connect the algorithm to the outbreak example. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
