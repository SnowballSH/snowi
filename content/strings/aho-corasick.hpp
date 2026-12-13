/**
 * Title: Aho-Corasick
 * Description: Find all occurrences of many patterns in a text.
 *   States are the prefixes of the patterns, 0 the empty one.
 *   `next[v][c]` follows letter `c` from state `v`. `link[v]` is
 *   the longest proper suffix of `v` that is a state. In state `v`,
 *   `words[v]` patterns end at the current text position.
 * Precondition: Text and patterns use `'a'` to `'z'`. Patterns are
 *   non-empty; duplicates count separately.
 * Time: $O(26 L)$ to build, $L$ the total pattern length; $O(|t| +
 *   L)$ for `count(t)`.
 * Interface:
 *   `AhoCorasick ac(pats)` takes a `vector<string>`. Every distinct
 *     prefix of a pattern is one state; states are numbered from 0 to
 *     `sz(ac.next) - 1` in order of insertion, and state 0 is the
 *     empty prefix.
 *   `ac.next[v][c]`, `c` in $[0, 26)$, is the state after reading the
 *     letter `c` in state `v`: the longest suffix of `v`'s string
 *     plus `c` that is a state. It is defined for every `v` and `c`;
 *     0 means nothing matches. Starting from `v = 0` and stepping
 *     once per text letter, `v` is the longest pattern prefix that
 *     ends at the current letter.
 *   `ac.link[v]` is the state of the longest proper suffix of `v`'s
 *     string that is a state; 0 for the root and its children.
 *   `ac.words[v]` (`ll`) is the number of patterns that are suffixes
 *     of `v`'s string, `v` itself included, duplicates counted: the
 *     patterns at `v` plus `words[link[v]]`.
 *   `ac.node[i]` is the state whose string is `pats[i]`; equal
 *     patterns share a state.
 *   `ac.q` lists all states in BFS order from `q[0] = 0`: `link[v]`
 *     always comes before `v`.
 *   `ac.count(t)` returns `occ` of size `sz(pats)`: `occ[i]` is the
 *     number of positions where `pats[i]` occurs in the lowercase
 *     text `t`, overlapping ones included. It may be called for any
 *     number of texts.
 * Usage:
 *   AhoCorasick ac(pats); // vector<string>
 *   vi occ = ac.count(t); // occ[i]: occurrences of pats[i]
 *   ll total = 0; // total matches across all patterns
 *   int state = 0;
 *   for (char ch : t) {
 *     state = ac.next[state][ch - 'a'];
 *     total += ac.words[state];
 *   }
 * Example:
 *   vector<string> pats{"he", "she", "his", "hers", "he"};
 *   string t = "ushers";
 *   AhoCorasick ac(pats);
 *   ac.count(t); // {1, 1, 0, 1, 1}
 *   // Every match as (pattern, end position). out[v]: nearest
 *   // state on the link path from v, v included, that ends a
 *   // pattern. Duplicate patterns report one index.
 *   int m = sz(ac.next);
 *   vi id(m, -1), out(m, -1);
 *   rep(i, 0, sz(pats)) id[ac.node[i]] = i;
 *   for (int u : ac.q) out[u] = id[u] >= 0 ? u : out[ac.link[u]];
 *   int v = 0;
 *   vector<pii> res;
 *   rep(i, 0, sz(t)) {
 *     v = ac.next[v][t[i] - 'a'];
 *     for (int u = out[v]; u >= 0; u = out[ac.link[u]])
 *       res.push_back({id[u], i}); // pats[id[u]] ends at t[i]
 *   } // res = {{1, 3}, {4, 3}, {3, 5}}
 * Notes: The links form the failure tree: `words[v]` sums the
 *   pattern ends on the path from `v` to the root (BFS order `q`),
 *   and `count` sums the hits over subtrees (reverse BFS order).
 *   Listing every match (Example) can output $Theta(|t| sqrt(L))$
 *   pairs; count when you can. Dynamic programming over the
 *   automaton handles "strings of length `m` that contain no
 *   pattern" (states with `words[v] = 0` only; matrix power for
 *   huge `m`), "maximum total score of matches", and "shortest
 *   string containing all patterns" (BFS over state and a mask of
 *   patterns seen; with `words` replaced by masks OR-ed along
 *   links). Queries "how often does pattern `i` occur in text `j`"
 *   offline: mark the text states and sum over the subtree of the
 *   pattern node in the failure tree (Euler tour and a Fenwick
 *   tree). Cues: many patterns against one text, "forbidden
 *   substrings", counting strings that avoid or contain given
 *   words. One pattern: use the prefix function.
 * Source: Aho, Corasick (1975); goto automaton as in kactl
 *   AhoCorasick (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

struct AhoCorasick {
  vector<array<int, 26>> next; // trie edges, then all moves
  vi link, node, q; // node[i]: state of pats[i]; q: BFS order
  vector<ll> words;
  AhoCorasick(const vector<string>& pats) : next(1) {
    for (auto& p : pats) {
      int v = 0;
      for (char ch : p) {
        int c = ch - 'a';
        if (!next[v][c])
          next[v][c] = sz(next), next.emplace_back();
        v = next[v][c];
      }
      node.push_back(v);
    }
    link.resize(sz(next)), words.resize(sz(next));
    for (int v : node) words[v]++;
    q = {0};
    rep(i, 0, sz(q)) {
      int v = q[i];
      words[v] += v ? words[link[v]] : 0;
      rep(c, 0, 26) {
        int u = next[v][c], w = v ? next[link[v]][c] : 0;
        if (!u) next[v][c] = w;
        else link[u] = w, q.push_back(u);
      }
    }
  }
  vi count(const string& t) {
    vi hits(sz(next)), res;
    int v = 0;
    for (char ch : t) hits[v = next[v][ch - 'a']]++;
    for (int i = sz(q); --i;) hits[link[q[i]]] += hits[q[i]];
    for (int u : node) res.push_back(hits[u]);
    return res;
  }
};
