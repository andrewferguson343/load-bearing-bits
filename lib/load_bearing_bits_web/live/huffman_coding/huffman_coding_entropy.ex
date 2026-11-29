defmodule LoadBearingBitsWeb.HuffmanCodingEntropyLive do
  @moduledoc """
  Article: Huffman Coding, lesson 01 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding: How Small Can It Get?")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:entropy} />
        <div class="lbb-prose">
          <h1 id="page-heading">How Small Can It Get?</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Shannon entropy H = −Σ p log₂ p
            - Entropy as the floor no lossless code can beat
            - Worked example: count the characters in a small file, compute H
            - Link to Load Bearing Math for the log/probability background
            Read: Wikipedia: Entropy (information theory); Sedgewick & Wayne §5.5
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
