defmodule LoadBearingBitsWeb.HuffmanCodingBuildingTheTreeLive do
  @moduledoc """
  Article: Huffman Coding, lesson 03 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding: Building the Tree")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:building_the_tree} />
        <div class="lbb-prose">
          <h1 id="page-heading">Building the Tree</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - The merge loop is a priority-queue loop (link to the Heaps series)
            - Worked tree for a small alphabet
            - Reading codes off the tree
            - Deterministic tie-breaking, so the decoder builds the same tree
            Read: CLRS §15.3 (HUFFMAN), §6.5
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
