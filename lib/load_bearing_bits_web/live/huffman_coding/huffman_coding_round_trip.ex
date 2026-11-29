defmodule LoadBearingBitsWeb.HuffmanCodingRoundTripLive do
  @moduledoc """
  Article: Huffman Coding, lesson 05 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding: Proving Nothing Got Lost")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:round_trip} />
        <div class="lbb-prose">
          <h1 id="page-heading">Proving Nothing Got Lost</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Round-trip testing: decode(encode(x)) == x
            - Hashing input and output to prove it
            - Edge cases: empty file, one distinct symbol, all 256 bytes
            - Measured ratio vs. the entropy floor
            Read: Your own test plan; Sedgewick & Wayne §5.5
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
