defmodule LoadBearingBitsWeb.HuffmanCodingBitsOnDiskLive do
  @moduledoc """
  Article: Huffman Coding, lesson 04 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding: Bits on Disk")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:bits_on_disk} />
        <div class="lbb-prose">
          <h1 id="page-heading">Bits on Disk</h1>

          <%!-- TODO(andrew) Write this page. Outline:
            - Files are bytes, codes are bits: a bit writer and reader
            - Padding the last byte, and how the decoder knows to stop
            - Storing the tree or code table in a header
            - Canonical Huffman codes as a compact header
            Read: Sedgewick & Wayne §5.5; Wikipedia: Canonical Huffman code
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
