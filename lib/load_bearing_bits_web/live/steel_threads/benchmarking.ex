defmodule LoadBearingBitsWeb.BenchmarkingLive do
  @moduledoc """
  Steel Thread: Benchmarking Without Lying to Yourself, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Benchmarking Without Lying to Yourself")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:benchmarking} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Benchmarking Without Lying to Yourself</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Run a benchmark once and you've measured your CPU's turbo boost, your OS's mood and
            whatever Chrome was doing in the background. Most bad performance claims aren't
            lies; they're one run, a reused input and a timer that included reading the file.
            Here's how to time code so the number means something.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Median of several runs, not one
            - A fresh input copy every run (sorted-in-place bites)
            - Keep file I/O out of the timer unless I/O is the point
            - Python's recursion limit and big inputs
            - Per-record time for extrapolating
            Read: Python timeit and sys docs
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
