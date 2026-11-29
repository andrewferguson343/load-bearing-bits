defmodule LoadBearingBitsWeb.LoopInvariantsLive do
  @moduledoc """
  Foundation: Loop Invariants, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Loop Invariants")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:loop_invariants} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Loop Invariants</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            A loop invariant is a unit test you run in your head: something that's true before
            the loop starts, stays true after every pass, and hands you the answer when the loop
            ends. It sounds like academic ceremony until you notice it's exactly what you do at
            1 A.M. staring at an off-by-one bug, asking “what's supposed to be true right here?”
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Initialization, maintenance, termination
            - Worked example: insertion sort
            - Invariants as assertions in real code
            Read: CLRS §2.1, §2.2
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
