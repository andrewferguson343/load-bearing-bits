defmodule LoadBearingBitsWeb.WhichVirusIdentifyingTheVirusLive do
  @moduledoc "Article: Which Virus Is This?, lesson 03 (the real-world example)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Which Virus Is This?: Identifying the Virus")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:which_virus} active_lesson={:identifying_the_virus} />
        <div class="lbb-prose">
          <h1 id="page-heading">Identifying the Virus</h1>

          <%!-- TODO(andrew) Connect the algorithm to identifying a virus. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
