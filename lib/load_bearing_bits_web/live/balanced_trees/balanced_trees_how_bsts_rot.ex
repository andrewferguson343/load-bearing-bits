defmodule LoadBearingBitsWeb.BalancedTreesHowBstsRotLive do
  @moduledoc """
  Article: Balanced Trees, lesson 01 of the Balanced Trees series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Balanced Trees: How a BST Rots")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:balanced_trees} active_lesson={:how_bsts_rot} />
        <div class="lbb-prose">
          <h1 id="page-heading">How a BST Rots</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Insert sorted data, watch the height
            - Measured: nodes visited per search, shuffled vs. sorted input
            - Why real-world data is often sorted (IDs, timestamps)
            Read: CLRS §12.2, §12.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
