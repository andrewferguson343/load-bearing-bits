defmodule LoadBearingBitsWeb.DepthFirstSearchLive do
  @moduledoc """
  Foundation: Depth-First Search, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Depth-First Search")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:depth_first_search} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Depth-First Search</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Depth-first search is how a stubborn person explores a maze: pick a corridor, follow
            it to a wall, and back up only as far as you have to. Stamp the clock when you walk
            into each room and again when you finally leave it, and those two numbers tell you
            where the cycles are, who's an ancestor of whom, and what order things have to
            happen in.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - DFS with white/gray/black coloring
            - Discovery and finish times
            - The parenthesis theorem
            - Classifying edges: tree, back, forward, cross
            - Worked trace
            Read: CLRS §20.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
