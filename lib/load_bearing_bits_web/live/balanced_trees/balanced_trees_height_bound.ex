defmodule LoadBearingBitsWeb.BalancedTreesHeightBoundLive do
  @moduledoc """
  Article: Balanced Trees, lesson 03 of the Balanced Trees series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Balanced Trees: Why the Height Stays Small")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:balanced_trees} active_lesson={:height_bound} />
        <div class="lbb-prose">
          <h1 id="page-heading">Why the Height Stays Small</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - The sparsest legal AVL tree
            - Fibonacci trees and the recurrence for the minimum node count
            - Height ≤ about 1.44 log₂ n
            Read: CLRS Problem 13-3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
