defmodule LoadBearingBitsWeb.ExamplePartOneLive do
  @moduledoc """
  Scaffold example: lesson 01 of the example series, with a Plotly chart wired up to show
  how the `PlotlyChart` hook is used. Delete it with the rest of the example topic.
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    traces = [%{x: [0, 1, 2, 3], y: [0, 1, 4, 9], type: "scatter", mode: "lines"}]
    {:ok, assign(socket, page_title: "Example Topic: Part One", traces: traces)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:example} active_lesson={:part_one} />
        <div class="lbb-prose">
          <h1 id="page-heading">Part One</h1>
          <%!-- TODO(andrew) Lesson prose. --%>
          <p>Placeholder: TODO(andrew)</p>
          <div
            id="example-chart"
            phx-hook="PlotlyChart"
            phx-update="ignore"
            data-plotly-data={Jason.encode!(@traces)}
            data-plotly-layout={Jason.encode!(%{})}
          />
        </div>
      </div>
    </Layouts.app>
    """
  end
end
