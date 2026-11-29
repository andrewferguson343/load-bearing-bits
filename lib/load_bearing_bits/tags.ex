defmodule LoadBearingBits.Tags do
  @moduledoc """
  Subject tags. Unlike collections, where each topic has one home, a topic can carry several
  tags. Topics list tag ids in their `tags` field; each tag gets a page at `/tags/<slug>`
  listing its public topics. Order here is display order.
  """

  @tags [
    # Scaffold example: replace it with this site's real subjects.
    # TODO(andrew) Placeholder label.
    %{id: :example_subject, slug: "example-subject", label: "Example Subject"},
    # TODO(andrew) Working labels for the CS 680 topics; rename freely.
    %{id: :data_structures, slug: "data-structures", label: "Data Structures"},
    %{id: :sorting, slug: "sorting", label: "Sorting"},
    %{id: :searching, slug: "searching", label: "Searching"},
    %{id: :graphs, slug: "graphs", label: "Graphs"},
    %{id: :greedy, slug: "greedy-algorithms", label: "Greedy Algorithms"},
    %{id: :compression, slug: "compression", label: "Compression"},
    %{id: :strings, slug: "string-matching", label: "String Matching"},
    %{id: :complexity, slug: "complexity", label: "Complexity"},
    %{id: :performance, slug: "performance", label: "Performance"}
  ]

  def all, do: @tags

  def ids, do: Enum.map(@tags, & &1.id)

  def fetch!(id), do: Enum.find(@tags, &(&1.id == id)) || raise("unknown tag #{inspect(id)}")

  def get_by_slug(slug), do: Enum.find(@tags, &(&1.slug == slug))

  def path(tag), do: "/tags/" <> tag.slug

  @doc "Tag structs for a topic, in the topic's own order."
  def for_topic(%{tags: ids}), do: Enum.map(ids, &fetch!/1)
  def for_topic(_topic), do: []
end
