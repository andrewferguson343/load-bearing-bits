defmodule LoadBearingBitsWeb.AsymptoticNotationLive do
  @moduledoc """
  Foundation: Big-O, Big-Omega and Big-Theta, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Big-O, Big-Omega and Big-Theta")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:asymptotic_notation} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Big-O, Big-Omega and Big-Theta</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Everyone says “that's O(n²)” in code review, and half of them mean something the
            notation doesn't say. Big-O isn't “the worst case” and it isn't “how fast it runs.”
            It's a promise about what happens once n gets big enough, up to a constant you're
            not allowed to ask about. Here's the precise version, with the c and the n₀ left in.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Formal definitions of O, Ω and Θ with c and n₀
            - Proving 3n² + 10n is Θ(n²)
            - The misconception: O is an upper bound, not the worst case
            - Common growth rates ranked
            Read: CLRS §3.1, §3.2, §3.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
