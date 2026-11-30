defmodule LoadBearingBitsWeb.QuicksortWorstCaseLive do
  @moduledoc """
  Steel Thread: Quicksort's Worst Case, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Quicksort's Worst Case")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:quicksort_worst_case} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Quicksort's Worst Case</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Quicksort is the fastest general-purpose sort most of us will ever write, right up
            until you hand it data that's already sorted. Pick the first element as the pivot
            and every partition peels off exactly one element, and your O(n log n) sort quietly
            becomes O(n²). The input you'd expect to be easiest is the worst one there is.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Partition in one picture
            - Why a sorted input gives n-1 and 0 splits
            - Fixes: random pivot, median-of-three
            - Chart: first-pivot vs. random-pivot on sorted input
            Read: CLRS §7.1, §7.2, §7.3, §7.4
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
