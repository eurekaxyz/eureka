/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

import Mathlib

set_option autoImplicit false

/-! Eureka open problem `erdos-743`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/743.lean` at 5f895c05f41b, theorem `erdos_743`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 743

*References:*
- [erdosproblems.com/743](https://www.erdosproblems.com/743)
- [ABCHPT21] Allen, Peter and Böttcher, Julia and Clemens, Dennis and Hladký, Jan and Piguet,
  Diana and Taraz, Anusch, *The tree packing conjecture for trees of almost linear maximum
  degree*. arXiv:2106.11720 (2021).
- [Bo83] Bollobás, Béla, *Some remarks on packing trees*. Discrete Math. (1983), 203-204.
- [Er81] Erdős, P., *On the combinatorial problems which I would most like to see solved*.
  Combinatorica (1981), 25-42.
- [Fi83] Fishburn, P. C., *Balanced integer arrays: a matrix packing theorem*. J. Combin. Theory
  Ser. A (1983), 98-101.
- [Fi83b] Fishburn, P. C., *Packing graphs with odd and even trees*. J. Graph Theory (1983),
  369-383.
- [GyLe78] Gyárfás, A. and Lehel, J., *Packing trees of different order into $K_n$*.
  Combinatorics (Proc. Fifth Hungarian Colloq., Keszthely, 1976), Colloq. Math. Soc. János Bolyai
  18 (1978), 463-469.
- [JKKO19] Joos, Felix and Kim, Jaehoon and Kühn, Daniela and Osthus, Deryk, *Optimal packings
  of bounded degree trees*. J. Eur. Math. Soc. (JEMS) (2019), 3573-3647.
- [JaMo24] Janzer, Barnabás and Montgomery, Richard, *Packing the largest trees in the tree
  packing conjecture*. arXiv:2403.10515 (2024).
-/

section

open Filter SimpleGraph

namespace Erdos743

/-- `IsPacking n S T` says that the graphs `T k`, for `k ∈ S`, pack into the complete graph
$K_n$ on `Fin n`.

That is, for each $k \in S$ there is an injective map $f_k : \{0, \ldots, k - 1\} \to
\{0, \ldots, n - 1\}$, such that the graphs `(T k).map (f k)` have pairwise disjoint edge sets.
Every graph on `Fin n` is a subgraph of $K_n$, so this says that $K_n$ contains pairwise
edge-disjoint copies of the graphs `T k`. -/
def IsPacking (n : ℕ) (S : Set ℕ) (T : (k : ℕ) → SimpleGraph (Fin k)) : Prop :=
  ∃ f : (k : S) → Fin k → Fin n, (∀ k : S, Function.Injective (f k)) ∧
    ∀ k l : S, (k : ℕ) < (l : ℕ) →
      Disjoint ((T k).map (f k)).edgeSet ((T l).map (f l)).edgeSet

/--
Let $T_2,\ldots,T_n$ be a collection of trees such that $T_k$ has $k$ vertices. Can we always
write $K_n$ as the edge disjoint union of the $T_k$?

A conjecture of Gyárfás, known as the tree packing conjecture. We state it as a packing. For
every $n$ and all trees $T_k$ on the vertex set `Fin k`, $2 \leq k \leq n$, there are injective
maps
$f_k : \{0, \ldots, k - 1\} \to \{0, \ldots, n - 1\}$ such that the graphs $f_k(T_k)$ are
pairwise edge-disjoint (see `IsPacking`). Every tree with $k$ vertices is isomorphic to a tree
on `Fin k`, so this covers every collection of trees.

A tree with $k$ vertices has $k - 1$ edges, and $\sum_{k=2}^{n} (k - 1) = \binom{n}{2}$ is the
number of edges of $K_n$. Hence the copies $f_k(T_k)$ of a packing cover every edge of $K_n$.
So a packing is the same as a decomposition of $K_n$ into copies of $T_2, \ldots, T_n$.
-/
theorem _root_.eureka_erdos_743 :
    ∀ n : ℕ, ∀ T : (k : ℕ) → SimpleGraph (Fin k),
      (∀ k ∈ Set.Icc 2 n, (T k).IsTree) → IsPacking n (Set.Icc 2 n) T := by
  sorry
