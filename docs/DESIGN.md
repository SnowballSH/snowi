# Design

## One source, four packets

Each item is one directory entry with a C++ file and a PyPy file. The
documentation lives in a header block at the top of each file, so a file
copied out of the repository still explains itself, and so the PDF cannot
drift from the code: `tools/build.py` parses the headers, strips them,
and hands Typst a manifest (`build/manifest.json`) with the fields, the
printable code and a typing hash.

`section.toml` fixes the order and whether an entry is in the 25-page
ICPC packet. The full packet prints everything, plus the `Interface`,
`Example`, `Notes` and `Source` fields and each item's figure
(`<item>.fig.typ`, drawn with `typst/fig.typ`).

## Typst

- `typst/bundle.typ` uses the experimental bundle export of Typst 0.15:
  one compile emits all four PDFs, sharing parsing and layout work.
  `make pdf-separate` compiles them one by one with `sys.inputs` instead,
  should bundle export change.
- Notes are Typst files included directly; `#full[...]`, `#icpc[...]`,
  `#cpp[...]` and `#py[...]` read the packet's state, so one note serves
  all four packets.
- The code font size is computed in a `context` block from the column
  width so that exactly `line-limit` (64) characters fit; the linter
  enforces 64 columns, so code never wraps.
- Code longer than 20 lines is split at blank lines into pieces that
  each stay in one column (pieces over 16 lines may still break), and an
  item's title, description, usage and file line stick to its first
  piece, so a column never ends with a header or inside a short function.
- Inconsolata is a variable font; the packets use weight 500, which
  prints darker than the regular cut at small sizes.
- The ICPC page limit is checked inside Typst (`counter(page).final()`),
  so an over-long packet fails the build instead of printing.
- PDFs are built with `--no-pdf-tags`: the accessibility tag tree was
  about three quarters of the file size for these code-dense pages and
  adds nothing to a printed notebook.
- The syntax theme (`typst/theme.tmTheme`) uses dark colors plus bold
  keywords and grey comments (Inconsolata has no italic), so it still
  reads on a grayscale printer.

## Typing hash

Each item prints the first six hex digits of an MD5 of its code with
whitespace (C++, kactl's `cpp -dD -P -fpreprocessed | tr -d '[:space:]'`)
or comments and blank lines (PyPy, a token stream with indentation as
structure) removed. Retyped code can be checked against it; the command
is in the Contest section.

The printed C++ command uses GCC's `cpp`, but `tools/snowi/hashing.py`
computes the same hash in Python (comments and literals scanned the way
`cpp -fpreprocessed` does: no line splicing, literals end at a newline,
the null directive and a column-0 `#pragma once` dropped), so the build
needs no C toolchain. It agreed with GCC 13 on every snippet and on 20,000
fuzzed inputs that GCC accepts; `make lint` re-checks every snippet
whenever GCC's `cpp` is available.

## Packet contents

The ICPC packets carry no contents list and no recognition advice
(notes wrap cues in `#full[...]`), and textbook facts are left out of all
notes. `icpc` in `section.toml` may name languages, because the PyPy code
is longer and its 25 pages fill first.

The full packets open with a contents list: one heading per section and
one line per item with its page, in two halves read top to bottom.
Figures are drawn at full size in points and printed at `fig-scale`
(`typst/fig.typ`), the one knob for trading figure size against pages.

## Tests

Every snippet has a stress test per language against an independent
brute force. C++ tests build in GNU C++17 mode with ASan, UBSan and
libstdc++ assertions (full `_GLIBCXX_DEBUG` with ASan was about 300
times slower).
`<bits/stdc++.h>` is precompiled once per flag set. ASan's fake stacks are
off (they made small calls about 1000 times slower). Rebuilds are decided
by content hashes, so restoring a file after a mutation check rebuilds.
The box is shared and memory-limited: at most one sanitized compile runs
at a time across all test runs (a file lock), and every test runs in a
transient systemd scope capped at 1.5 GB. PyPy tests load snippets and
their declared dependencies into one namespace, as when you paste them
into one file. Python `Example` fields are written as doctests. The build
prints them as Python code with the expected output in comments.

## Style

Code is formatted by clang-format and ruff with 64 columns and two-space
indentation, so it fits the three-column landscape layout. C++ follows
kactl's terse conventions with clearer names; PyPy code avoids recursion
and uses flat lists for speed.
