defmodule LoadBearingBitsWeb.LinkedListInsertionSortLive do
  @moduledoc """
  Steel Thread: Insertion Sort on a Linked List Isn't Faster, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Insertion Sort on a Linked List Isn't Faster")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:linked_list_insertion_sort} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Insertion Sort on a Linked List Isn't Faster</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Insertion sort on an array spends its life shifting elements over to make room. A
            linked list inserts in O(1) with no shifting at all, so it should be faster, right?
            Nope. You traded shifting for walking, and you still have to walk to the right spot
            every time. The O(n²) never went anywhere.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Insertion sort's two jobs: find the spot, make room
            - Array: cheap find, expensive room
            - Linked list: cheap room, expensive find
            - Measured: both on the same data, and why the array wins on cache
            Read: CLRS §2.1, §10.1, §10.2
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
