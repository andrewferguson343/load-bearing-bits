defmodule LoadBearingBits.Topics do
  @moduledoc """
  Registry of the site's topics. Keep a topic off `:public_topics` in config while you work on
  it, then add its id to the list and redeploy when you're ready to share it.

  Fields on each topic:

    * `collection` - id from `LoadBearingBits.Collections` (or `nil`)
    * `kind` - `:series` for multi-part topics, `:steel_thread` for single-page quickies,
      `:foundation` for short primers on the basics (collection `:foundations`)
    * `published_on` - `Date` it went public; orders "Recently posted" and drives the "New"
      badge. Not displayed (`nil` sorts last).
    * `summary` - one line for cards; `card_summary/1` falls back to `description`
    * `featured` - the landing page's featured topic (first visible one wins)
    * `tags` - subject tag ids from `LoadBearingBits.Tags` (a topic can have several)
    * `prerequisites` - ids of foundation topics to read first; shown as "Before you start"
      in the topic's sidebar. Only public ones appear.
  """

  @dev_routes? Application.compile_env(:load_bearing_bits, :dev_routes, false)
  @public_topics Application.compile_env(:load_bearing_bits, :public_topics, [])

  @topics [
    # First article: listed first, and featured in dev. In test only :example is public, so
    # :example stays the featured fallback there.
    %{
      id: :outbreak_tree,
      tags: [:graphs, :greedy],
      collection: :algorithms,
      kind: :series,
      published_on: nil,
      summary: nil,
      featured: true,
      prerequisites: [],
      number: "15",
      # TODO(andrew) Working title and lesson titles.
      label: "Tracing an Outbreak with a Tree",
      description: "Prim's algorithm, put to work tracing an outbreak.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/outbreak-tree"},
        %{
          key: :prims_algorithm,
          number: "01",
          label: "Prim's Algorithm",
          path: "/outbreak-tree-prims-algorithm"
        },
        %{
          key: :tracing_an_outbreak,
          number: "02",
          label: "Tracing an Outbreak",
          path: "/outbreak-tree-tracing-an-outbreak"
        }
      ]
    },
    %{
      id: :which_virus,
      tags: [:strings, :searching],
      collection: :algorithms,
      kind: :series,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "16",
      # TODO(andrew) Working title and lesson titles.
      label: "Which Virus Is This?",
      description: "How a lab names a virus without ever seeing it.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/which-virus"},
        %{key: :dna_basics, number: "01", label: "DNA Basics", path: "/which-virus-dna-basics"},
        %{key: :rabin_karp, number: "02", label: "Rabin-Karp", path: "/which-virus-rabin-karp"},
        %{
          key: :identifying_the_virus,
          number: "03",
          label: "Identifying the Virus",
          path: "/which-virus-identifying-the-virus"
        }
      ]
    },
    # Scaffold example: shows the shape of a two-part series and backs the test suite
    # (config/test.exs makes it public there). When a real topic replaces it, repoint the
    # `:example` / `/example` references in test/ and config/test.exs at that topic.
    %{
      id: :example,
      tags: [:example_subject],
      collection: :example_collection,
      kind: :series,
      # Set to the date it goes public: orders "Recently posted" and drives the "New" badge (not shown).
      published_on: nil,
      # Optional one-line card summary; cards fall back to the description
      summary: nil,
      featured: true,
      # Foundation ids to read first, shown as "Before you start" (see Topics.prerequisites/1)
      prerequisites: [],
      number: "01",
      # TODO(andrew) Placeholder label and description.
      label: "Example Topic",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/example"},
        %{
          key: :part_one,
          number: "01",
          label: "Part One",
          path: "/example-part-one",
          description: "Placeholder: TODO(andrew) write this lesson's description."
        },
        %{key: :part_two, number: "02", label: "Part Two", path: nil}
      ]
    },
    # CS 680 skeletons (docs/topic-ideas/README.md). Hooks are drafts; descriptions are placeholders.
    %{
      id: :huffman_coding,
      tags: [:compression, :greedy, :data_structures],
      collection: :algorithms,
      kind: :series,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:asymptotic_notation],
      number: "01",
      label: "Huffman Coding",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/huffman-coding"},
        %{
          key: :entropy,
          number: "01",
          label: "How Small Can It Get?",
          path: "/huffman-coding-entropy"
        },
        %{
          key: :greedy_choice,
          number: "02",
          label: "The Greedy Choice",
          path: "/huffman-coding-greedy-choice"
        },
        %{
          key: :building_the_tree,
          number: "03",
          label: "Building the Tree",
          path: "/huffman-coding-building-the-tree"
        },
        %{
          key: :bits_on_disk,
          number: "04",
          label: "Bits on Disk",
          path: "/huffman-coding-bits-on-disk"
        },
        %{
          key: :round_trip,
          number: "05",
          label: "Proving Nothing Got Lost",
          path: "/huffman-coding-round-trip"
        }
      ]
    },
    %{
      id: :heaps,
      tags: [:data_structures, :sorting, :graphs],
      collection: :algorithms,
      kind: :series,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:asymptotic_notation, :loop_invariants],
      number: "02",
      label: "Heaps",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/heaps"},
        %{
          key: :tree_in_an_array,
          number: "01",
          label: "A Tree in an Array",
          path: "/heaps-tree-in-an-array"
        },
        %{key: :heapsort, number: "02", label: "Heapsort", path: "/heaps-heapsort"},
        %{
          key: :prims_algorithm,
          number: "03",
          label: "Prim's and Decrease-Key",
          path: "/heaps-prims-algorithm"
        },
        %{
          key: :searching,
          number: "04",
          label: "Where Heaps Fall Apart",
          path: "/heaps-searching"
        }
      ]
    },
    %{
      id: :balanced_trees,
      tags: [:data_structures, :searching],
      collection: :algorithms,
      kind: :series,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:asymptotic_notation],
      number: "03",
      label: "Balanced Trees",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/balanced-trees"},
        %{
          key: :how_bsts_rot,
          number: "01",
          label: "How a BST Rots",
          path: "/balanced-trees-how-bsts-rot"
        },
        %{
          key: :rotations,
          number: "02",
          label: "Four Rotations",
          path: "/balanced-trees-rotations"
        },
        %{
          key: :height_bound,
          number: "03",
          label: "Why the Height Stays Small",
          path: "/balanced-trees-height-bound"
        },
        %{
          key: :avl_vs_red_black,
          number: "04",
          label: "AVL vs. Red-Black",
          path: "/balanced-trees-avl-vs-red-black"
        }
      ]
    },
    # Foundations: short primers on the basics. Registry order is the suggested reading order.
    %{
      id: :asymptotic_notation,
      tags: [:complexity],
      collection: :foundations,
      kind: :foundation,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "04",
      label: "Big-O, Big-Omega and Big-Theta",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/asymptotic-notation"}
      ]
    },
    %{
      id: :loop_invariants,
      tags: [:complexity],
      collection: :foundations,
      kind: :foundation,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "05",
      label: "Loop Invariants",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/loop-invariants"}
      ]
    },
    %{
      id: :recurrences,
      tags: [:complexity, :sorting],
      collection: :foundations,
      kind: :foundation,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:asymptotic_notation],
      number: "06",
      label: "Recurrences and the Master Theorem",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/recurrences"}
      ]
    },
    %{
      id: :depth_first_search,
      tags: [:graphs, :searching],
      collection: :foundations,
      kind: :foundation,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "07",
      label: "Depth-First Search",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/depth-first-search"}
      ]
    },
    # Steel Threads: single-page quickies, one idea each.
    %{
      id: :heapify_is_linear,
      tags: [:data_structures, :complexity],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:asymptotic_notation],
      number: "08",
      label: "Why Heapify Is O(n)",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/heapify-is-linear"}
      ]
    },
    %{
      id: :dna_query_length,
      tags: [:strings, :searching],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "09",
      label: "How Long Should a DNA Query Be?",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/dna-query-length"}
      ]
    },
    %{
      id: :quicksort_worst_case,
      tags: [:sorting],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [:recurrences],
      number: "10",
      label: "Quicksort's Worst Case",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/quicksort-worst-case"}
      ]
    },
    %{
      id: :benchmarking,
      tags: [:performance],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "11",
      label: "Benchmarking Without Lying to Yourself",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/benchmarking"}
      ]
    },
    %{
      id: :linked_list_insertion_sort,
      tags: [:sorting, :data_structures],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "12",
      label: "Insertion Sort on a Linked List Isn't Faster",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/linked-list-insertion-sort"}
      ]
    },
    # Applied steel thread (docs/topic-ideas/README.md, Tier 3): a real system first, the
    # algorithm as the way to explain it.
    %{
      id: :rsync,
      tags: [:strings, :searching],
      collection: :steel_threads,
      kind: :steel_thread,
      published_on: nil,
      summary: nil,
      featured: false,
      prerequisites: [],
      number: "13",
      # TODO(andrew) Working title.
      label: "How rsync Knows What Changed",
      description: "Placeholder: TODO(andrew) write this topic's description.",
      lessons: [
        %{key: :overview, number: "00", label: "Overview", path: "/rsync"}
      ]
    }
  ]

  def all, do: @topics

  def fetch!(id), do: Enum.find(@topics, &(&1.id == id)) || raise("unknown topic #{inspect(id)}")

  @doc "Topics visible for this build: public ones, plus everything when dev_routes is on."
  def visible, do: Enum.filter(@topics, &public?(&1.id))

  @doc "Path to a topic's first lesson, used as its entry point link."
  def entry_path(topic), do: topic.lessons |> List.first() |> Map.fetch!(:path)

  def public?(topic_id) do
    @dev_routes? or topic_id in @public_topics
  end

  @doc "The visible topic flagged `featured`, or `nil`."
  def featured, do: Enum.find(visible(), & &1.featured)

  @doc "The newest `limit` visible topics by `published_on`; undated ones come last."
  def recent(limit \\ 5) do
    {dated, undated} = Enum.split_with(visible(), & &1.published_on)

    dated
    |> Enum.sort_by(& &1.published_on, {:desc, Date})
    |> Kernel.++(undated)
    |> Enum.take(limit)
  end

  @doc "Visible topics of one kind (`:series`, `:foundation` or `:steel_thread`), newest first."
  def by_kind(kind), do: recent(length(@topics)) |> Enum.filter(&(&1.kind == kind))

  @doc """
  The visible foundations a topic lists as prerequisites, in the order listed.
  Unknown or not-yet-public ids are skipped, so a topic can name a foundation before it ships.
  """
  def prerequisites(%{prerequisites: ids}) do
    Enum.flat_map(ids, fn id ->
      case Enum.find(@topics, &(&1.id == id)) do
        %{kind: :foundation} = topic -> if public?(topic.id), do: [topic], else: []
        _ -> []
      end
    end)
  end

  def prerequisites(_topic), do: []

  @doc "Visible topics carrying a tag, in registry order."
  def with_tag(tag_id), do: Enum.filter(visible(), &(tag_id in Map.get(&1, :tags, [])))

  # Topic kinds as browsable types. Foundations and Steel Threads already have a page each
  # (their collections), so those link there; Articles get their own page.
  # TODO(andrew) "Foundations" is Load Bearing Math's name: rename it here, in Collections
  # and in Layouts.kind_label/1 if this site wants its own.
  @kinds [
    %{id: :series, label: "Articles", path: "/articles"},
    %{
      id: :foundation,
      label: "Foundations",
      path: "/collections/foundations",
      collection: :foundations
    },
    %{
      id: :steel_thread,
      label: "Steel Threads",
      path: "/collections/steel-threads",
      collection: :steel_threads
    }
  ]

  @doc """
  Every topic kind as a browsable type: `id`, `label`, the page that lists it, and for the
  kinds whose page is a collection, that collection's id.
  """
  def kinds, do: @kinds

  @doc "Kinds that at least one visible topic has, in display order."
  def used_kinds do
    used = visible() |> Enum.map(& &1.kind) |> MapSet.new()
    Enum.filter(@kinds, &(&1.id in used))
  end

  @doc "Tags that at least one visible topic uses, in the Tags registry's display order."
  def used_tags do
    used = visible() |> Enum.flat_map(&Map.get(&1, :tags, [])) |> MapSet.new()
    Enum.filter(LoadBearingBits.Tags.all(), &(&1.id in used))
  end

  @doc "Visible topics in a collection, in registry order."
  def in_collection(collection_id), do: Enum.filter(visible(), &(&1.collection == collection_id))

  @doc "How many topics in a collection are still unpublished (a count only, never names)."
  def upcoming_count(collection_id) do
    Enum.count(@topics, &(&1.collection == collection_id and not public?(&1.id)))
  end

  @doc "Published within the last `days` days of `today`."
  def new?(topic, today \\ Date.utc_today(), days \\ 14)
  def new?(%{published_on: nil}, _today, _days), do: false

  def new?(%{published_on: date}, today, days) do
    Date.diff(today, date) in 0..days
  end

  @doc "One-line text for cards: `summary` if set, otherwise the full `description`."
  def card_summary(topic), do: topic[:summary] || topic.description

  @doc "Lessons with a page, i.e. not the \"Soon\" placeholders."
  def published_lesson_count(topic), do: Enum.count(topic.lessons, & &1.path)
end
