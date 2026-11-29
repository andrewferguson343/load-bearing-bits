defmodule LoadBearingBitsWeb.BalancedTreesLive do
  @moduledoc """
  Article: Balanced Trees, lesson 00 of the Balanced Trees series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Balanced Trees")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:balanced_trees} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Balanced Trees</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Insert a million shuffled records into a binary search tree and you get lookups in
            a couple dozen steps. Insert the same million records already sorted and you get a
            linked list in a tree costume, and every lookup walks the whole damn thing. Two
            Soviet mathematicians, Adelson-Velsky and Landis, fixed this in 1962 with one rule
            and four rotations.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Every BST operation is O(h): height is the whole game
            - Map of the series
            Read: CLRS §12.1–12.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
