defmodule LoadBearingBitsWeb.HeapsPrimsAlgorithmLive do
  @moduledoc """
  Article: Heaps, lesson 03 of the Heaps series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Heaps: Prim's and Decrease-Key")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heaps} active_lesson={:prims_algorithm} />
        <div class="lbb-prose">
          <h1 id="page-heading">Prim's and Decrease-Key</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Minimum spanning trees in one picture
            - Prim's as a priority-queue loop
            - Decrease-key, and the cost with a binary heap
            Read: CLRS §6.5, §21.2
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
