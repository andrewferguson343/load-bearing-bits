defmodule LoadBearingBitsWeb.BalancedTreesAvlVsRedBlackLive do
  @moduledoc """
  Article: Balanced Trees, lesson 04 of the Balanced Trees series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Balanced Trees: AVL vs. Red-Black")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:balanced_trees} active_lesson={:avl_vs_red_black} />
        <div class="lbb-prose">
          <h1 id="page-heading">AVL vs. Red-Black</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Red-black's looser rule
            - Tradeoff: AVL is shorter (faster lookups), red-black rotates less (cheaper writes)
            - Who uses which (standard library maps, databases)
            Read: CLRS §13.1; Sedgewick & Wayne §3.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
