defmodule LoadBearingBitsWeb.WhichVirusDnaBasicsLive do
  @moduledoc "Article: Which Virus Is This?, lesson 01 (DNA background)."
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Which Virus Is This?: DNA Basics")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:which_virus} active_lesson={:dna_basics} />
        <div class="lbb-prose">
          <h1 id="page-heading">DNA Basics</h1>

          <%!-- TODO(andrew) The DNA and virus background. --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
