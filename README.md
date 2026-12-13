# snowi

A competitive programming library and notebook for ICPC and UCup, in C++17
and PyPy, in the spirit of kactl. Every snippet is stress-tested, and the
printed packets are generated from the sources with Typst.

## Packets

`make pdf` writes four PDFs to `build/pdf/`:

| File | Contents |
|---|---|
| `snowi-icpc-cpp.pdf` | ICPC team reference document, C++ (25 of 25 pages) |
| `snowi-icpc-py.pdf` | ICPC team reference document, PyPy (25 of 25 pages) |
| `snowi-full-cpp.pdf` | Everything: all snippets, examples, notes, guides (C++, 59 pages) |
| `snowi-full-py.pdf` | Everything (PyPy, 62 pages) |

The ICPC packets follow the North America / World Finals rules: letter
paper, single-sided, at most 25 pages, university and team name upper
left, page number upper right. **Set your university and team name in
`config/packets.toml`**. The build fails if
an ICPC packet goes over the page limit.

The Contest setup note prints the commands and filenames from `[commands]`
in `config/packets.toml`. Edit them to match your contest machines. The
default C++ flag is `-std=gnu++17`. Use `CXX` and `CPP` to select the local
compiler and preprocessor for testing and linting.

The ICPC packets hold code and facts only: no table of contents, no
recognition advice, no worked examples. The full packets add every
snippet's Interface (what to pass, what comes back, what each callback
must do), its figure, Example and Notes, the full-only notes, the technique
finder and a cue table that maps statement shapes to techniques. An item
can be in the ICPC packet of one language only (`icpc = ["cpp"]` in
`section.toml`), since PyPy code is longer.

The notes state general ideas, not solutions to particular problems.
`docs/COVERAGE.md` records how they were checked against several training
sets and which one-problem material was later removed.

## Requirements

- Typst 0.15 or newer (`typst`), GCC with GNU C++17 support (tested with
  g++ 13), PyPy 7.3.15 (`pypy3`, Python 3.9), and Python 3.11+ for the tools.
- For `make lint`: `clang-format` and `ruff` (`uv tool install clang-format ruff`).
- Tools are looked up on `PATH`, then in `~/.local/bin`; override with
  `TYPST=...` and `PYPY=...`. The tests compile with `CXX` (default `g++`,
  arguments allowed, e.g. `CXX="ccache g++"`). `make pdf` needs no C
  compiler: the typing hash is computed in Python, and `make lint` checks
  it against GCC's preprocessor `CPP` (default `cpp`) when one is present.
- macOS: `g++` and `cpp` there are Clang, which lacks `<bits/stdc++.h>` and
  `-fpreprocessed`. With Homebrew GCC: `make test CXX=g++-16` and
  `make lint CPP=cpp-16`.

## Commands

```
make pdf                      build the four PDFs (one Typst bundle compile)
make test                     all stress tests: C++ (ASan/UBSan) and PyPy
                              (each test runs in a 1.5 GB memory scope)
make test ITEM=ds/segtree     one item; ITEM=ds for a section; ONLY=cpp|py
make lint                     headers, 64-column code, clang-format, ruff
python3 tools/build.py --report icpc-py   columns used per entry
make format                   apply clang-format and ruff format
make check                    lint, test and pdf
```

## Layout

```
config/packets.toml   section order, team names, layout, page limit
content/<section>/    snippets (.hpp, .py), notes (.typ), section.toml
tests/<section>/      stress tests (<item>.test.cpp, test_<item>.py)
tools/                build.py, test.py, lint.py and the snowi package
typst/                packet layout, bundle entry point, print theme
fonts/                Inconsolata (OFL), the code font
```

`CONTRIBUTING.md` specifies the snippet header format, the code style
and the test conventions. `docs/DESIGN.md` explains the design choices,
`docs/COVERAGE.md` the coverage of the training sets.

## Using a snippet

Copy the implementation below the file name in the notebook. The blocks
with a bar on the left show how to call or adapt it. If an entry has a
**Uses** line, copy those implementations first, including any dependencies
they list. Copy each implementation once.

In C++, paste the definitions below the aliases and macros in
`content/contest/template.cpp` and above `main()`. Put the calls in
`main()`, or replace `main()` if the example defines its own, as the
random generator does. Compile with `-std=gnu++17`. Some snippets use
GCC extensions such as `__int128` and policy-based data structures.

In PyPy, paste the definitions above `main()` in
`content/contest/template.py` and call them from `main()`. The full packet
shows expected example results as comments so you can paste the code into
a script.

## Licence

The code is original, written for this repository, with ideas credited in
each snippet's `Source` field (mostly kactl, the AtCoder Library and maspy's
library, all CC0). Inconsolata is under the SIL Open Font License.
