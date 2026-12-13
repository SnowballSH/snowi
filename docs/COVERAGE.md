# Coverage of the training sets

One section per problem set, then the pass that made the notes general.

## General ideas only (December 2026)

The sections below describe passes that aimed at covering every problem of
a training set. A later pass reversed part of that: the packet is a guide to
general ideas, so material that only served one problem was removed.

- Every reference to a particular contest problem or training packet is
  gone from the printed text, including the worked examples in *Technique
  finder* and the packet names in `Source` fields.
- Facts, constructions and cue rows that only match one statement were
  deleted, or replaced by one shorter general statement when they were the
  only place an idea was stated. About 900 lines of notes went, 52 cue rows
  among them.
- No new fact was added, so nothing needed a new check.

The reachability and coverage numbers in the sections below describe the
packet as it was after each pass. They no longer hold: a problem whose key
idea was specific to it is no longer reachable from a cue, by design.

## UCup Seasons 4-5

Goal: every theorem or niche fact needed by the 474 training problems of
UCup Seasons 4-5 (from the "UCup S4-S5 Training" material: problem
catalog, full solutions, 23 study packets) is stated somewhere in the
packet, and every problem's key idea is reachable from a recognition cue.

### Method

1. Each problem was assigned to one or more areas by its topic tags (problems
   with only generic tags such as greedy or constructive went to the
   constructive area); every problem got at least one area.
2. One agent per area read every assigned solution in full, listed the
   non-basic facts it relies on, checked whether snowi already states each
   one, and otherwise added it to the area's notes after verifying it by
   brute force, exact computation, or against the standard statement.
   Facts that belonged to another area's notes were handed off as exact text
   and applied by that area (or by a mop-up pass) after re-verification.
3. A guide agent mapped all 474 problems (and the 14 problems of S5 Extra
   Stage 1) to rows of the cue table in *Recognition cues*.
4. Three read-only reviewers tried to refute every added claim; their
   confirmed findings were fixed. A visual check of every ICPC page
   followed.

The same pass also removed textbook facts and moved recognition advice out
of the ICPC packet (see CONTRIBUTING.md).

### Numbers

| Area | Problems read | Facts already stated | Facts added | Handed off |
|---|---|---|---|---|
| Algebra and probability | 70 | 82 | 26 | 8 |
| Combinatorics | 82 | 91 | 28 | 19 |
| Constructive and ad hoc | 81 | 28 | 33 | 4 |
| Dynamic programming | 90 | 72 | 24 | 5 |
| Data structures | 91 | 89 | 46 | 13 |
| Games, matroids, randomisation | 56 | 46 | 9 | 11 |
| Graphs and flows | 53 | 52 | 32 | 9 |
| Number theory | 93 | 41 | 28 | 21 |
| Strings and geometry | 58 | 50 | 39 | 3 |
| Trees | 43 | 46 | 12 | 4 |
| **Total** (problems counted per area) | 717 | 597 | 277 | 97 |

Fact counts are (problem, fact) pairs, so a fact used by several problems
counts several times. Handed-off facts were applied by their target area or
by the mop-up (15 applied there, 47 already stated by then, 1 rejected as
too elementary). Every one of the 474 problems appears in an area report,
and every one maps to a cue row.

The review found and fixed 58 issues in the notes (1 high, 17 medium,
40 low). The best rational approximation with a bounded denominator
can be either the last convergent within the bound or a semiconvergent.

Known gap: none recorded. A fact the DP area could not verify (the
rectilinear Steiner tree on a rectangle boundary, S5-1 M) was later added to
*Geometry facts* by the strings-and-geometry area, checked against exact
Steiner trees on small grids.

## KAIST 16th ICPC Mock Competition (2026)

Goal: find what the 13 problems (A to M) need that snowi does not state, add
the ideas worth keeping, and make every problem's key idea reachable from a
recognition cue. Additions went to the full packet only: the ICPC packets are
at their 25-page limit and did not change.

### Method

1. Every problem was solved and its solution checked against one independent
   brute force. Every sample was rerun separately, and the two interactive
   problems (D, I) ran against local interactors.
2. Each fact and tool the solutions use was looked up in snowi and given a
   print status. A read-only review then searched `content/` for every gap,
   under alternative wordings, and confirmed the print statuses against the
   text of all four PDFs.
3. 14 reusable ideas went into the notes, written as general facts rather than
   contest write-ups. Each statement has its own fresh brute force or exact
   check of its wording (a measurement for the relabelling speed-up), with a
   deliberately wrong variant to show the check can fail. The same holds for
   the claims in the new cue rows.
4. Three read-only reviews of the additions raised 10 findings, all fixed, on
   the wording of statements, one layout regression in the full PyPy packet
   and cue rows with no note behind them. The statements those fixes changed
   were then checked a second time by separate code.

### Numbers

| Status before the additions | Facts | Tools |
|---|---|---|
| Both ICPC packets | 1 | 12 |
| C++ ICPC packet only | 0 | 1 |
| Full packet only | 0 | 2 |
| Partly stated | 10 | 2 |
| Missing | 66 | 0 |
| Textbook, not needed | 12 | 17 |
| **Total** | 89 | 34 |

Review: all 78 missing or partly stated rows were searched and none moved to
stated. 7 rows had their notes corrected, with no change of status. 32 rows
were spot-checked, and all 68 file and line citations resolved.

Cues: before the additions the key ideas of 3 problems (F, H, M) were
reachable from a cue. All 13 now are, through 17 new rows in *Recognition
cues* and 2 extended lines in *Technique finder*.

### Ideas added

| # | Idea | Problem | Note |
|---|---|---|---|
| 1 | All minimum cuts from the residual SCCs, global cuts, their count | B | *Flow and cut modelling*, pointer in `flow/global-min-cut` |
| 2 | Exactly X ways by double-and-add, exactly X domino tilings on two rails, snake graphs | L | *Constructive problems and invariants*, *Number theory facts* |
| 3 | Commuting moves | A | *Constructive problems and invariants* |
| 4 | Wake-up lists | A | *Sqrt decomposition and small tricks* |
| 5 | Paths through a chain of rectangles, binomial kernel | E | *Counting formulas*, *Polynomial techniques* |
| 6 | Weighted tree medians | K | *Tree techniques* |
| 7 | Three-part split | M | *Constructive problems and invariants* |
| 8 | Neighbour-distinct grid colouring | I | *Constructive problems and invariants* |
| 9 | One question per level in a query, injective transcripts | D | *Constructive problems and invariants*, pointer in `misc/interactive` |
| 10 | Removing a block so a scan succeeds | H | *DP techniques* |
| 11 | Sequential overwrite on a functional graph | J | *Graph theory facts* |
| 12 | Greedy walk to the root, stable bucket split and parity in centroid decomposition, relabelling first | G | *Tree techniques* |
| 13 | Best in a group | J | *Designing a segment tree node* |
| 14 | Partition into collapsing segments | C | *DP techniques* |

The other missing facts were judged problem-specific and left out.

Known gaps:

- The snake construction for L is tested, not proven, for every X. A continued
  fraction that fits was found for every X below 12,000,000, for the top
  1,500,000 values below 2^30 and on random samples in between, so about 1.3%
  of the range is exhaustive. *Number theory facts* marks its bound as
  empirical. L itself has no gap: the two-rail construction in *Constructive
  problems and invariants* is proven from the exact transfer table of each
  block, and it was accepted by the judge.
- That is the only judge verdict. The other solutions were checked locally,
  since no judge was available.
- The cactus representation in *All minimum cuts* is a citation, not computed.
  Flow statements were tested with integer weights only.
- *Sequential overwrite* is exhaustive up to n = 4 and random above. The
  Hamiltonian path claims in the colouring bullet are exhaustive up to 36
  cells, and larger boards rest on a proof.
- The relabelling speed-ups were measured on one loaded box.

## UCup Season 4 Semifinals and Season 5 Stages 4-8 (2026)

Goal: the same as for Seasons 4-5 above, for the 87 problems added to the
training collection after that pass: the Season 4 Semifinals (13) and their
warm-up (8), Season 5 Stage 4 (13), and Season 5 Stages 5 to 8 (53).
Additions went to the full packet only: the text of both ICPC packets is
byte-identical to before (pdftotext of the old and new PDFs compared).

### Method

1. Every problem has a full write-up in the collection, solved and
   stress-tested against an independent brute force, then reviewed by a
   second agent.
2. Four area agents read every write-up, listed the non-basic facts each
   solution relies on, looked each one up in snowi under alternative
   wordings, and gave it a print status confirmed against the text of the
   four PDFs. They proposed additions for the reusable gaps.
3. Three writers on disjoint files added the ideas worth keeping, as general
   facts rather than contest write-ups. Each printed statement has its own
   fresh brute force or exact check, with a deliberately wrong variant to
   show the check can fail.
4. A cue agent made every key idea reachable from *Recognition cues* or
   *Technique finder*, checking the claims in the new rows the same way.
5. Two read-only reviews of the additions raised 11 findings, all fixed.
   A second, independent pass then tried to refute every added statement
   with fresh code, testing each algorithm exactly as written and dropping
   each condition to see whether it is needed. It raised 21 findings (2
   medium, 19 low), all fixed. The medium ones: a huge number of
   alternating moves was clamped instead of reduced modulo the cycle
   length, and seven cue rows pointed to ideas no note stated (their right
   cells are now self-contained).

### Numbers

| Area | Problems | Both ICPC packets | Full only | Partly stated | Missing | Textbook | Problem-specific |
|---|---|---|---|---|---|---|---|
| Algebra, number theory and probability | 23 | 14 | 9 | 10 | 20 | 22 | 24 |
| Data structures, DP and trees | 25 | 10 | 10 | 13 | 10 | 18 | 24 |
| Graphs, strings and geometry | 18 | 14 | 19 | 10 | 9 | 13 | 15 |
| Constructive, games and interactive | 21 | 2 | 14 | 10 | 12 | 21 | 26 |
| **Total** | 87 | 40 | 52 | 43 | 51 | 74 | 89 |

Counts are (problem, fact) pairs. The audits proposed 41 note additions:
38 were added, 2 merged into existing facts, and 1 (a two-run design
heuristic) became a cue row instead. One older bullet was corrected: an
adaptive judge cannot beat a deterministic strategy that is right within
the limit for every fixed object; the old text demanded an injective
transcript, which is stronger than needed.

Cues: before the additions the key ideas of 30 of the 87 problems were
reachable from a cue or a finder line. Now 86 are, through 53 new rows in
*Recognition cues*. The exception is S4-SF F, which was unsolved in contest
and has no known key idea.

### Ideas added

| # | Idea | Problems | Note |
|---|---|---|---|
| 1 | Universal Euclid (floor walks in any monoid) | S5-6 J | *Number theory facts* |
| 2 | Orders of affine maps and triangular matrices mod $P$ | S5-6 J | *Number theory facts* |
| 3 | Modulo $2^k$: inverses, exact division, divisibility test | S4-SFW C, S4-SFW G | *Number theory facts* |
| 4 | Square roots modulo $p^e$ | S5-4 I | *Number theory facts* |
| 5 | Balanced marks in every window (converse of balanced words) | S5-8 J | *Number theory facts* |
| 6 | Sums of powers by power-residue class | S5-7 C | `numtheory/primitive-root` Notes |
| 7 | Cycles of blocks: $N [x^N] ln 1/(1 - B)$, power sums | S5-6 A | *Generating functions* |
| 8 | Iterates of a series are polynomial in $m$ | S5-6 M | *Generating functions* |
| 9 | Sum thresholds: threshold graphs and the insertion DP; Euler's Eulerian series | S4-SFW B | *Counting formulas* |
| 10 | Partitions in a box, $q$-binomials | S5-5 C | *Counting formulas* |
| 11 | Falling moments: the transposed divide-and-conquer product | S5-5 F | *Polynomial techniques* |
| 12 | Frieze rule (Conway-Coxeter) and its determinant form | S5-6 B | *Linear algebra facts* |
| 13 | Cyclic 0/1 strings as polynomials over $FF_2$ | S5-7 M | *Linear algebra facts* |
| 14 | Electrical flow, star-mesh elimination | S5-8 H | *Linear algebra facts* |
| 15 | Concave gap costs: the candidate stack | S5-8 F | *DP techniques* |
| 16 | Two centres: quadrangle inequality, level-by-level sweep | S5-5 J | *DP techniques* |
| 17 | Signed digits | S5-6 K | *DP techniques* |
| 18 | Segment-tree node lengths, the splitting node | S5-5 A | *Designing a segment tree node* |
| 19 | Dynamic MST, offline | S5-6 F | *Offline techniques* |
| 20 | Peeling leaves | S5-4 B | *Tree techniques* |
| 21 | Pairs priced $max(c_u, c_v)$ | S4-SFW E | *Graph theory facts* |
| 22 | Labels (time, resource) with random pick-up points | S5-8 G | *Graph theory facts* |
| 23 | Parameterised matching | S5-8 E | *String facts* |
| 24 | Primitive vectors and convex lattice polygons | S5-8 M | *Geometry facts* |
| 25 | Triangle around a point | S5-5 E | *Geometry facts* |
| 26 | Power diagram | S5-7 H | *Geometry facts* |
| 27 | Discrete bounce period | S5-5 B | *Geometry facts* |
| 28 | Steiner formula, least perimeter inside a convex polygon | S5-8 I | *Geometry facts* |
| 29 | Remoteness; moves that fail with one shared chance | S5-8 K | *Game theory* |
| 30 | Mixed strategies by LP | S5-4 F | *Game theory* |
| 31 | Huge alternating move counts: thresholds, cycles, undo | S5-6 C | *Game theory* |
| 32 | At most $L$ equal items in a row | S5-8 D | *Constructive problems and invariants* |
| 33 | Rotor-router | S5-6 D | *Constructive problems and invariants* |
| 34 | Threshold jobs | S5-7 J | *Constructive problems and invariants* |
| 35 | Warnsdorff search with random tie-breaks | S5-7 L | *Constructive problems and invariants* |
| 36 | Forest labels from DFS brackets (merged into Two runs) | S5-5 I | *Constructive problems and invariants* |
| 37 | $[l, r] xor k$ as aligned blocks | S5-4 G | *Bit tricks* |
| 38 | Edge-count and sign-only oracles | S5-6 L, S4-SF D | `misc/interactive` Notes |
| 39 | Random relabelling against a non-adaptive judge | S5-7 L | `misc/interactive` Notes |
| 40 | Deque passes with few distinct values; answers that suit many objects | S5-5 H | `misc/interactive` Notes |

Known gaps:

- S4-SF F has no cue row: it was unsolved in contest and no key idea is known.
- *Bit tricks*: that $[l, r] xor k$ merges into at most $B$ ranges is
  exhaustive for $B <= 8$, not proven; the $2 B - 2$ aligned blocks are.
- *Constructive problems and invariants*: the knight's tour success rates
  of the Warnsdorff bullet are Monte Carlo estimates.
- *Geometry facts*: the rounded polygon is checked against stadium and
  scaled-body families, not proven optimal among all regions.
- The source solutions were checked locally, not on a judge. For S5-7 M
  only an upper bound on the round count is known for $n = 16$.
