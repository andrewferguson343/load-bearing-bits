defmodule LoadBearingBitsWeb.HeapsTreeInAnArrayLive do
  @moduledoc """
  Article: Heaps, lesson 01 of the Heaps series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Heaps: A Tree in an Array")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heaps} active_lesson={:tree_in_an_array} />
        <div class="lbb-prose">
          <h1 id="page-heading">A Tree in an Array</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Parent and child index math (CLRS is 1-indexed; Python is 0-indexed)
            - Sift up and sift down
            - Insert and extract-min, and why both are O(log n)
            - Building a heap bottom-up (link to the heapify Steel Thread)
            Read: CLRS §6.1, §6.2, §6.3; Sedgewick & Wayne §2.4
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
