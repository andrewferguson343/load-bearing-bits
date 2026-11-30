defmodule LoadBearingBitsWeb.DnaQueryLengthLive do
  @moduledoc """
  Steel Thread: How Long Should a DNA Query Be?, a single-page topic. Skeleton from the CS 680 topic backlog
  (docs/topic-ideas/README.md).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "How Long Should a DNA Query Be?")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:dna_query_length} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">How Long Should a DNA Query Be?</h1>

          <%!-- Draft hook (Claude). Rewrite it in your voice or keep it. --%>
          <p>
            DNA has four letters. Search a human genome for a three-letter pattern and you'll
            get tens of millions of hits, nearly all of them coincidence. So how long does a
            query have to be before a match means something? About log base 4 of the size of the
            data, and the proof is one line of probability.
          </p>

          <%!-- TODO(andrew) Write this page. Outline:
            - Probability a random position matches: 4⁻ᵐ
            - Expected random matches ≈ n·4⁻ᵐ
            - Solve for m: m > log₄ n
            - Same n·p argument sizes Rabin-Karp's spurious hits and rsync's chunks: link
              "How rsync Knows What Changed" (/rsync)
            Read: CLRS §32.1, §32.2; Sedgewick & Wayne §5.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
