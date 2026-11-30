defmodule LoadBearingBitsWeb.Router do
  use LoadBearingBitsWeb, :router

  import LoadBearingBitsWeb.SEO, only: [put_canonical_path: 2]

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {LoadBearingBitsWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug LoadBearingBitsWeb.ContentSecurityPolicy
    plug :put_canonical_path
  end

  pipeline :admin do
    plug :admin_basic_auth
  end

  # Deploy health check for Railway (see HealthController and railway.json).
  scope "/", LoadBearingBitsWeb do
    get "/health", HealthController, :show
  end

  # Crawler files, served dynamically so they can use the configured host.
  scope "/", LoadBearingBitsWeb do
    get "/robots.txt", SitemapController, :robots
    get "/sitemap.xml", SitemapController, :sitemap
  end

  # Private: read submitted work inquiries. Credentials come from
  # ADMIN_USERNAME / ADMIN_PASSWORD (see config/runtime.exs); without them it 404s.
  scope "/", LoadBearingBitsWeb do
    pipe_through [:browser, :admin]

    get "/work-inquiries", WorkController, :index
  end

  scope "/", LoadBearingBitsWeb do
    pipe_through :browser

    get "/", PageController, :home
    get "/about", PageController, :about
    get "/work-with-me", WorkController, :show
    post "/work-with-me", WorkController, :create
    get "/topics", PageController, :topics
    get "/articles", PageController, :articles
    get "/collections/:slug", PageController, :collection
    get "/tags/:slug", PageController, :tag

    live "/sources", SourcesLive

    # One live_session per topic, so TopicAuth gates its pages behind `public_topics`.
    live_session :example, on_mount: {LoadBearingBitsWeb.TopicAuth, :example} do
      live "/example", ExampleLive
      live "/example-part-one", ExamplePartOneLive
    end

    live_session :huffman_coding, on_mount: {LoadBearingBitsWeb.TopicAuth, :huffman_coding} do
      live "/huffman-coding", HuffmanCodingLive
      live "/huffman-coding-entropy", HuffmanCodingEntropyLive
      live "/huffman-coding-greedy-choice", HuffmanCodingGreedyChoiceLive
      live "/huffman-coding-building-the-tree", HuffmanCodingBuildingTheTreeLive
      live "/huffman-coding-bits-on-disk", HuffmanCodingBitsOnDiskLive
      live "/huffman-coding-round-trip", HuffmanCodingRoundTripLive
    end

    live_session :heaps, on_mount: {LoadBearingBitsWeb.TopicAuth, :heaps} do
      live "/heaps", HeapsLive
      live "/heaps-tree-in-an-array", HeapsTreeInAnArrayLive
      live "/heaps-heapsort", HeapsHeapsortLive
      live "/heaps-prims-algorithm", HeapsPrimsAlgorithmLive
      live "/heaps-searching", HeapsSearchingLive
    end

    live_session :balanced_trees, on_mount: {LoadBearingBitsWeb.TopicAuth, :balanced_trees} do
      live "/balanced-trees", BalancedTreesLive
      live "/balanced-trees-how-bsts-rot", BalancedTreesHowBstsRotLive
      live "/balanced-trees-rotations", BalancedTreesRotationsLive
      live "/balanced-trees-height-bound", BalancedTreesHeightBoundLive
      live "/balanced-trees-avl-vs-red-black", BalancedTreesAvlVsRedBlackLive
    end

    live_session :asymptotic_notation,
      on_mount: {LoadBearingBitsWeb.TopicAuth, :asymptotic_notation} do
      live "/asymptotic-notation", AsymptoticNotationLive
    end

    live_session :loop_invariants, on_mount: {LoadBearingBitsWeb.TopicAuth, :loop_invariants} do
      live "/loop-invariants", LoopInvariantsLive
    end

    live_session :recurrences, on_mount: {LoadBearingBitsWeb.TopicAuth, :recurrences} do
      live "/recurrences", RecurrencesLive
    end

    live_session :depth_first_search,
      on_mount: {LoadBearingBitsWeb.TopicAuth, :depth_first_search} do
      live "/depth-first-search", DepthFirstSearchLive
    end

    live_session :heapify_is_linear,
      on_mount: {LoadBearingBitsWeb.TopicAuth, :heapify_is_linear} do
      live "/heapify-is-linear", HeapifyIsLinearLive
    end

    live_session :dna_query_length, on_mount: {LoadBearingBitsWeb.TopicAuth, :dna_query_length} do
      live "/dna-query-length", DnaQueryLengthLive
    end

    live_session :quicksort_worst_case,
      on_mount: {LoadBearingBitsWeb.TopicAuth, :quicksort_worst_case} do
      live "/quicksort-worst-case", QuicksortWorstCaseLive
    end

    live_session :benchmarking, on_mount: {LoadBearingBitsWeb.TopicAuth, :benchmarking} do
      live "/benchmarking", BenchmarkingLive
    end

    live_session :linked_list_insertion_sort,
      on_mount: {LoadBearingBitsWeb.TopicAuth, :linked_list_insertion_sort} do
      live "/linked-list-insertion-sort", LinkedListInsertionSortLive
    end

    live_session :rsync, on_mount: {LoadBearingBitsWeb.TopicAuth, :rsync} do
      live "/rsync", RsyncLive
    end

    live_session :outbreak_tree, on_mount: {LoadBearingBitsWeb.TopicAuth, :outbreak_tree} do
      live "/outbreak-tree", OutbreakTreeLive
      live "/outbreak-tree-prims-algorithm", OutbreakTreePrimsAlgorithmLive
      live "/outbreak-tree-tracing-an-outbreak", OutbreakTreeTracingAnOutbreakLive
    end

    live_session :which_virus, on_mount: {LoadBearingBitsWeb.TopicAuth, :which_virus} do
      live "/which-virus", WhichVirusLive
      live "/which-virus-dna-basics", WhichVirusDnaBasicsLive
      live "/which-virus-rabin-karp", WhichVirusRabinKarpLive
      live "/which-virus-identifying-the-virus", WhichVirusIdentifyingTheVirusLive
    end
  end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:load_bearing_bits, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard",
        metrics: LoadBearingBitsWeb.Telemetry,
        csp_nonce_assign_key: :csp_nonce

      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end

    # Preview the branded error pages: /dev/errors/404, /dev/errors/500
    scope "/dev", LoadBearingBitsWeb do
      pipe_through :browser

      get "/errors/:status", ErrorPreviewController, :show
    end
  end

  defp admin_basic_auth(conn, _opts) do
    case Application.get_env(:load_bearing_bits, :admin_basic_auth) do
      [username: username, password: password]
      when is_binary(username) and username != "" and is_binary(password) and password != "" ->
        Plug.BasicAuth.basic_auth(conn, username: username, password: password)

      _not_configured ->
        conn
        |> send_resp(404, "Not Found")
        |> halt()
    end
  end
end
