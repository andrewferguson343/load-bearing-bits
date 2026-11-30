# Topic Ideas: From CS 680 (Advanced Algorithms)

Topic backlog drawn from SNHU CS 680 (`snhu-courses/cs-680-advanced-algorithms`). The rule for
choosing them: **pick topics where writing the article is the studying.** Explaining a topic to a
reader is the fastest way to find the parts you don't understand yet.

Ranked by grade weight × difficulty × how soon the course needs it.

**Skeletons exist for every topic below:** registry entries in `lib/load_bearing_bits/topics.ex`
(all gated, none in `public_topics`), routes, and one page per lesson under
`lib/load_bearing_bits_web/live/{huffman_coding,heaps,balanced_trees,foundations,steel_threads}/`.
Each entry page opens with a draft hook; every page has its outline and reading list in a
`TODO(andrew)` comment. Run `mix phx.server` and they all show up in dev.

**Where to research:** section numbers are for **CLRS, *Introduction to Algorithms*, 4th ed.
(2022)**, the course textbook. They differ from the 3rd edition (for example, Greedy is Ch 15
here, Ch 16 there). Outside sources fill the gaps CLRS leaves: AVL trees, entropy, bit-level I/O
and benchmarking. Cite them if you use them.

## Tier 1: Series (the flagships)

### 0. Tracing an Outbreak with a Tree (the first article)

Featured and listed first. Lives in `lib/load_bearing_bits_web/live/outbreak_tree/`.

- 00 Overview
- 01 Prim's Algorithm, with the Elixir implementation
- 02 Tracing an Outbreak: the real-world example

**Read:**
- CLRS **§21.1** Growing a minimum spanning tree (the cut property, Theorem 21.1), **§21.2** Kruskal's and Prim's

### 1. Huffman Coding, End to End
**Helps with:** 7-1 Short Paper, 7-2 Quiz, 9-1 Project Two (27% of the grade)

- Entropy as the compression floor: H = −Σ p log₂ p (link to Load Bearing Math)
- The greedy choice property and the **exchange argument**, the proof-style material the 7-2 quiz is most likely to test
- Building the tree with a priority queue, including deterministic tie-breaking so the decoder rebuilds the same tree
- Bits on disk: padding, headers, storing the tree (debugging the silent bit bugs in advance)
- Proving the round trip is lossless

**Read:**
- CLRS **§15.1** Activity selection: the cleanest exchange argument in the book; learn the proof shape here first
- CLRS **§15.2** Elements of the greedy strategy: the greedy-choice property and optimal substructure, defined
- CLRS **§15.3** Huffman codes: the algorithm, its cost analysis, and the two lemmas that prove it optimal (greedy choice + optimal substructure). **Most important section for 7-1, 7-2 and 9-1.**
- CLRS **§6.5** Priority queues: the queue the Huffman loop runs on
- [Sedgewick & Wayne, *Algorithms* §5.5 Data Compression](https://algs4.cs.princeton.edu/55compression/): Huffman with real bit I/O (`BinaryStdIn`/`BinaryStdOut`), writing the tree into the file, and padding. CLRS skips all of this.
- [Canonical Huffman code (Wikipedia)](https://en.wikipedia.org/wiki/Canonical_Huffman_code): a compact way to store the code table in the header
- [Entropy (information theory) (Wikipedia)](https://en.wikipedia.org/wiki/Entropy_(information_theory)): the H formula and why it's a lower bound
- [Huffman coding (Wikipedia)](https://en.wikipedia.org/wiki/Huffman_coding): good worked examples for checking your tree figure

### 2. The Heap: One Data Structure, Four Jobs
**Helps with:** 1-3 Short Paper, 3-1 Activity, 3-2 Quiz, 8-1 Activity, 9-1 Project Two

- Array layout (parent at ⌊(i−1)/2⌋), sift up and sift down
- Heap sort
- Prim's algorithm and decrease-key
- Why a heap is terrible for search (DFS with pruning), the setup for 8-1
- The lesson: the same structure is right or wrong depending on which operation dominates

**Read:**
- CLRS **§6.1** Heaps: array layout and parent/child index math. CLRS indexes from 1 (parent ⌊i/2⌋); Python lists index from 0 (parent ⌊(i−1)/2⌋).
- CLRS **§6.2** Maintaining the heap property (MAX-HEAPIFY): the sift-down, plus its recurrence
- CLRS **§6.3** Building a heap: the loop-invariant proof and the **O(n) bound**
- CLRS **§6.4** The heapsort algorithm
- CLRS **§6.5** Priority queues: insert, extract, increase/decrease-key
- CLRS **§21.2** Kruskal's and Prim's algorithms: why Prim's needs decrease-key, and its cost with a binary heap
- CLRS **§20.3** Depth-first search: the search half of 8-1's heap + DFS
- [Sedgewick & Wayne §2.4 Priority Queues](https://algs4.cs.princeton.edu/24pq/): array diagrams, swim/sink code; easier to read than CLRS pseudocode

### 3. Balanced Trees: Why BSTs Rot and How AVL Fixes Them
**Helps with:** 2-2 Assignment, 4-1 Activity, 8-1 Activity

- Sorted input turns a BST into a linked list
- The four rotation cases
- The Fibonacci-tree proof that height ≤ ~1.44 log n
- AVL vs. red-black (CLRS teaches red-black; the assignment wants AVL)

**Read:**
- CLRS **§12.1–12.3** Binary search trees: search, insert, delete, and why the height h is everything (every operation is O(h))
- CLRS **§13.1** Properties of red-black trees: the other way to stay balanced, for the comparison
- CLRS **§13.2** Rotations: left/right rotation pseudocode. AVL uses the same rotations.
- CLRS **Problem 13-3** AVL trees (end of Ch 13): the only place CLRS covers AVL. It walks you through proving the O(lg n) height (the Fibonacci argument) and designing BALANCE and AVL-INSERT. Basically the 4-1 assignment as a homework problem.
- [AVL tree (Wikipedia)](https://en.wikipedia.org/wiki/AVL_tree): the four rotation cases (LL, RR, LR, RL), with diagrams
- [Sedgewick & Wayne §3.3 Balanced Search Trees](https://algs4.cs.princeton.edu/33balanced/): 2-3 trees and left-leaning red-black trees; good for the "AVL vs. red-black" angle

## Tier 2: Foundations (cheap quiz prep, safe to write in fragments)

Write these **instead of** quiz study notes, not on top of them.

| Topic | Covers | Helps with | Read |
|---|---|---|---|
| Θ, O and Ω, Precisely | The c and n₀ definitions; the "O means worst case" mistake | 1-4 Quiz | CLRS **§3.1** (informal), **§3.2** (formal definitions), **§3.3** (standard functions) |
| Loop Invariants | Initialization, maintenance, termination; insertion sort as the example | 1-4 Quiz | CLRS **§2.1** (insertion sort + invariants), **§2.2** (analyzing it) |
| Recurrences and the Master Theorem | Merge sort vs. quicksort | 2-1 Assignment | CLRS **§2.3** (merge sort), **§4.3** (substitution), **§4.4** (recursion trees), **§4.5** (master method) |
| DFS Discovery/Finish Times | Discovery and finish times, edge classification, tracing | 3-2 Quiz | CLRS **§20.3**: the parenthesis theorem, the white-path theorem, tree/back/forward/cross edges |

## Tier 3: Steel Threads (one idea each)

| Topic | The idea | Helps with | Read |
|---|---|---|---|
| Why Heapify Is O(n), Not O(n log n) | Σ h/2ʰ converges; a nice crossover with the math site | 3-1, 3-2 | CLRS **§6.3** (the bound), **Appendix A.1** (the series it leans on) |
| How Long Should a DNA Query Be? | Expected random matches ≈ n·4⁻ᵐ, so choose m > log₄ n | 4-2 Short Paper | CLRS **§32.1** (naive matching), **§32.2** (Rabin-Karp, including its expected spurious-hit analysis); [Sedgewick & Wayne §5.3 Substring Search](https://algs4.cs.princeton.edu/53substring/) |
| Why Quicksort Goes Quadratic on Sorted Data | First-element pivots fail on sorted input | 2-1 Assignment | CLRS **§7.1** (partition), **§7.2** (worst/best case), **§7.3** (randomized version), **§7.4** (analysis) |
| Benchmarking Without Lying to Yourself | Median of runs, a fresh input each run, I/O kept out of the timing, the recursion limit | 2-1, 3-1, 8-1, 9-1 | Not a CLRS topic. Python [`timeit`](https://docs.python.org/3/library/timeit.html) (its notes on why min/median beat mean), [`sys.setrecursionlimit`](https://docs.python.org/3/library/sys.html#sys.setrecursionlimit) |
| Insertion Sort on a Linked List Isn't Faster | Shifting is cheap, but you still walk to the right spot first | 2-2 Assignment | CLRS **§2.1** (insertion sort), **§10.1** (arrays), **§10.2** (linked lists) |
| How rsync Knows What Changed | Rabin-Karp's rolling hash, applied: content-defined chunking finds an edit in a huge file. Companion to the DNA steel thread (same n·p argument) | 4-2 Short Paper | CLRS **§32.2**; Tridgell & Mackerras, "The rsync algorithm" (ANU TR-CS-96-05, 1996); Muthitacharoen, Chen & Mazières, "A Low-bandwidth Network File System" (SOSP 2001) |

**Applied steel-thread rule:** start from a real system and bring in the algorithm as the way to
explain it, the way Load Bearing Math does. More in that style (not scaffolded): winnowing for
plagiarism detection, Spanning Tree Protocol in Ethernet switches, clustering by cutting MST
edges, randomized-Prim's mazes, and "Prim's is Dijkstra with one line changed".

**Bonus for 8-1's "alternative solution":** CLRS **§11.2** (hash tables with chaining) and **§11.3** (hash functions) back up the "use a dict instead" argument with real analysis.

## Two warnings

1. **Turnitin will match papers against this site.** If an article goes public before the paper
   it resembles is submitted, that reads as self-plagiarism. Write in dev, keep the topic off
   `:public_topics`, and make it public only after the grade comes in. Use your own example data,
   not the ANI or Strat Data sets.
2. **Time.** The CS 680 sprint has about 10 hours of slack. An article written *instead of*
   studying costs nothing extra; one written *on top of* studying comes out of that slack.
   Huffman, the heap and the quiz foundations replace work you'd do anyway. The rest can wait
   until after the term.
