defmodule LoadBearingBitsWeb.RsyncLive do
  @moduledoc """
  Steel Thread: How rsync Knows What Changed, a single-page topic. Applied Rabin-Karp, from the
  topic backlog (docs/topic-ideas/README.md, Tier 3).
  """
  use LoadBearingBitsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "How rsync Knows What Changed")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={assigns[:current_scope]}>
      <div class="lbb-lesson">
        <Layouts.lesson_toc active_topic={:rsync} active_lesson={:overview} />
        <div class="lbb-prose">
          <h1 id="page-heading">How rsync Knows What Changed</h1>

          <%!-- TODO(andrew) Write this page. Hook (pitch): edit one line of a 2 GB file and
            rsync sends kilobytes, not gigabytes, without the two copies ever being on the
            same machine. Outline:
            - The problem: a diff needs both copies; fixed 4 KB blocks fail because one
              inserted byte shifts every boundary
            - A hash that slides: a string as a number in base d mod q, rolled in O(1)
              (Rabin-Karp). rsync's weak checksum is Adler-32-style, not polynomial: same
              rolling idea, different function
            - Cutting where the content says: chunk wherever the hash's low k bits are zero,
              so boundaries move with the content (LBFS, restic, borg). Interactive: insert
              a byte, watch one chunk change
            - Collisions are a budget: spurious hits ≈ n/q, expected chunk size 2^k; the
              same n·p argument as "How Long Should a DNA Query Be?" (/dna-query-length)
            - Hostile input: a fixed hash has a buildable O(nm) worst case; a random
              modulus fixes it
            Read: CLRS §32.2; Tridgell & Mackerras, "The rsync algorithm" (ANU
            TR-CS-96-05, 1996); Muthitacharoen, Chen & Mazières, "A Low-bandwidth Network
            File System" (SOSP 2001); Sedgewick & Wayne §5.3
          --%>
          <p>Placeholder: TODO(andrew)</p>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
