defmodule LoadBearingBitsWeb.HeapsHeapsortLive do
  @moduledoc """
  Article: Heaps, lesson 02 of the Heaps series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Heaps: Heapsort")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heaps} active_lesson={:heapsort} />
        <div class="lbb-prose">
          <h1 id="page-heading">Heapsort</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Build, then repeatedly extract
            - In place, O(n log n) guaranteed, and not stable
            - Why it loses to quicksort in practice anyway (cache behavior)
            Read: CLRS §6.4
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
