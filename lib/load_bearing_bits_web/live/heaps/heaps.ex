defmodule LoadBearingBitsWeb.HeapsLive do
  @moduledoc """
  Article: Heaps, lesson 00 of the Heaps series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Heaps")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heaps} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Heaps</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Heapsort, Prim's spanning trees, Dijkstra's shortest paths and the timer queue under
            Node's event loop all lean on the same thing: a binary tree that doesn't exist. No
            nodes, no pointers, just an array and a little index math. It's the most useful fake
            tree in computer science, right up until you ask it to find something. Then it's
            nearly useless.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - The heap property in one sentence
            - The one operation a heap is great at, and the one it's terrible at
            - Map of the series: four jobs for one structure
            Read: CLRS Ch 6 (intro)
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
