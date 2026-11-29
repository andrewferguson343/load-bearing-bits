defmodule LoadBearingBitsWeb.RecurrencesLive do
  @moduledoc """
  Foundation: Recurrences and the Master Theorem, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Recurrences and the Master Theorem")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:recurrences} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Recurrences and the Master Theorem</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Merge sort and quicksort both split the problem in two and recurse. One is
            guaranteed O(n log n); the other can fall over into O(n²). The difference hides in
            one line of math, the recurrence, and once you can read one, the Master Theorem
            hands you the running time without drawing a single tree.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Writing the recurrence for merge sort
            - Recursion trees
            - The substitution method
            - The master method's three cases
            - Quicksort's best and worst recurrences
            Read: CLRS §2.3, §4.3, §4.4, §4.5
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
