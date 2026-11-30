defmodule LoadBearingBitsWeb.HeapifyIsLinearLive do
  @moduledoc """
  Steel Thread: Why Heapify Is O(n), a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Why Heapify Is O(n)")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:heapify_is_linear} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Why Heapify Is O(n)</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Build a heap by inserting n items one at a time and it costs O(n log n). Build it
            bottom-up from the same array and it costs O(n). That's not a rounding error, it's a
            different growth rate. The trick is that most of a heap is leaves that do no work at
            all, and a series you've seen before proves the rest never adds up to more than a
            small multiple of n.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - How many nodes sit at each height
            - Work per node is its height
            - The sum Σ h/2ʰ and why it converges
            - Chart: n log n vs. n, measured
            Read: CLRS §6.3, Appendix A.1
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
