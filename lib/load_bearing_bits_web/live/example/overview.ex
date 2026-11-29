defmodule LoadBearingBitsWeb.ExampleLive do
  @moduledoc """
  Scaffold example: lesson 00 of the example series. Copy this shape for a real topic's
  overview, then delete it (see `LoadBearingBits.Topics`).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Example Topic")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:example} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Example Topic</h1>
          <%!-- TODO(andrew) Overview prose. KaTeX renders $inline$ and $$display$$ math. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
