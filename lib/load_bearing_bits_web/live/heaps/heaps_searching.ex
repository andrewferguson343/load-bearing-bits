defmodule LoadBearingBitsWeb.HeapsSearchingLive do
  @moduledoc """
  Article: Heaps, lesson 04 of the Heaps series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Heaps: Where Heaps Fall Apart")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heaps} active_lesson={:searching} />
        <div class="lbb-prose">
          <h1 id="page-heading">Where Heaps Fall Apart</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Searching a heap for an arbitrary value
            - Depth-first search over the array, with pruning
            - Measuring it: nodes visited vs. a balanced tree and a hash table
            - Same structure, right or wrong depending on which operation dominates
            Read: CLRS §20.3, §11.2
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
