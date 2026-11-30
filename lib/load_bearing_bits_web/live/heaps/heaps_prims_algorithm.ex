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

          <%!-- TODO(andrew) Write this page. The data-structure view of Prim's: the MST
            problem and why greedy is safe live in the article "Tracing an Outbreak with a Tree"
            (/outbreak-tree); link there instead of re-explaining them. Outline:
            - Prim's as a priority-queue loop (one-line recap, link the article for the why)
            - Decrease-key, and the cost with a binary heap: O(E log V)
            - Lazy vs. eager Prim's: push duplicates and skip stale entries instead of
              decrease-key (what most real implementations do)
            - Dense graphs: the O(V²) array version beats the heap once E ≈ V²
            Read: CLRS §6.5, §21.2; Sedgewick & Wayne §4.3 (LazyPrimMST, PrimMST)
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
