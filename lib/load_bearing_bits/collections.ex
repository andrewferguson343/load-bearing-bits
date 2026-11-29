defmodule LoadBearingBits.Collections do
  @moduledoc """
  Registry of the groups topics are filed under (see `collection` on each topic in
  `LoadBearingBits.Topics`). Each one gets a card on the landing page and a
  page at `/collections/<slug>`.

  `:point_loads` holds single-page quickies (`kind: :point_load`) and `:foundations` holds
  short primers (`kind: :foundation`, listed in suggested reading order). Both get their
  own strip on the landing page instead of a card in the collections grid.
  """

  @collections [
    %{
      id: :foundations,
      slug: "foundations",
      name: "Foundations",
      # TODO(andrew) Placeholder description.
      description: "Placeholder: TODO(andrew) describe the Foundations collection.",
      # Sorts after the themed collections on the Topics page, just above Point Loads; the
      # landing page places its strip explicitly and ignores this.
      order: 98
    },
    # Themed collections (what the topics are used for) go here, ordered by `order`.
    # Scaffold example: replace it with this site's real collections.
    %{
      id: :example_collection,
      slug: "example-collection",
      # TODO(andrew) Placeholder name and description.
      name: "Example Collection",
      description: "Placeholder: TODO(andrew) describe this collection.",
      order: 1
    },
    %{
      id: :algorithms,
      slug: "algorithms",
      # TODO(andrew) Working name and placeholder description.
      name: "Algorithms and Data Structures",
      description: "Placeholder: TODO(andrew) describe this collection.",
      order: 2
    },
    %{
      id: :point_loads,
      slug: "point-loads",
      name: "Point Loads",
      # TODO(andrew) Placeholder description.
      description: "Placeholder: TODO(andrew) describe the Point Loads collection.",
      order: 99
    }
  ]

  def all, do: Enum.sort_by(@collections, & &1.order)

  @doc "Collections shown as cards in the landing page grid. Foundations and Point Loads get their own strips."
  def grid, do: Enum.reject(all(), &(&1.id in [:foundations, :point_loads]))

  def fetch!(id),
    do: Enum.find(@collections, &(&1.id == id)) || raise("unknown collection #{inspect(id)}")

  def get_by_slug(slug), do: Enum.find(@collections, &(&1.slug == slug))

  def path(collection), do: "/collections/" <> collection.slug
end
