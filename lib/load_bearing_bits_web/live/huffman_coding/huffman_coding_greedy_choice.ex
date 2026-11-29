defmodule LoadBearingBitsWeb.HuffmanCodingGreedyChoiceLive do
  @moduledoc """
  Article: Huffman Coding, lesson 02 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding: The Greedy Choice")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:greedy_choice} />
        <div class="lbb-prose">
          <h1 id="page-heading">The Greedy Choice</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - What 'greedy' means and why it usually fails
            - The greedy-choice property and optimal substructure
            - The exchange argument, warmed up on activity selection
            - Why merging the two rarest symbols first is safe
            Read: CLRS §15.1, §15.2, §15.3 (the two lemmas)
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
