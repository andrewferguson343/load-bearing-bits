defmodule LoadBearingBitsWeb.HuffmanCodingLive do
  @moduledoc """
  Article: Huffman Coding, lesson 00 of the Huffman Coding series. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Huffman Coding")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:huffman_coding} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">Huffman Coding</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            Somewhere in your Downloads folder there's a zip file a third the size of what's
            inside it, and nothing got thrown away to make it fit. Every byte comes back
            exactly. The core of that trick is from 1952: a grad student named David Huffman
            worked it out because his professor offered a term paper as an alternative to the
            final exam. It still runs inside every ZIP, PNG and JPEG you've ever opened, and
            it's about forty lines of code, if you get the bits right.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - What lossless compression promises
            - Fixed-length vs. variable-length codes: why ASCII wastes bits
            - Prefix codes: why no code can be the start of another
            - Map of the series
            Read: CLRS §15.3 (intro)
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
