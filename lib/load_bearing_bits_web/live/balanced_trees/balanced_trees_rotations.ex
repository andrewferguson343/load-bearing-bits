defmodule LoadBearingBitsWeb.BalancedTreesRotationsLive do
  @moduledoc """
  Article: Balanced Trees, lesson 02 of the Balanced Trees series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Balanced Trees: Four Rotations")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:balanced_trees} active_lesson={:rotations} />
        <div class="lbb-prose">
          <h1 id="page-heading">Four Rotations</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - The AVL rule: balance factor in -1, 0, 1
            - Left and right rotations
            - The four cases: LL, RR, LR, RL
            - Updating heights on the way back up
            Read: CLRS §13.2, Problem 13-3; Wikipedia: AVL tree
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
