defmodule LoadBearingBitsWeb.OutbreakTreeLive do
  @moduledoc "Article: Tracing an Outbreak with a Tree, lesson 00 (overview)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Tracing an Outbreak with a Tree")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:outbreak_tree} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Tracing an Outbreak with a Tree</h1>

          <%!-- TODO(andrew) Overview. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
