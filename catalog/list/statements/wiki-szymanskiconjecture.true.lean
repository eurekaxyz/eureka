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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `wiki-szymanskiconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/SzymanskiConjecture.lean` at 5f895c05f41b, theorem `szymanski_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Szymanski's conjecture

Szymanski's conjecture says that every permutation $\sigma$ of the vertices of the
$n$-dimensional hypercube $Q_n$ can be routed with edge-disjoint paths in the doubly directed
hypercube. That is, each vertex $v$ gets a path from $v$ to $\sigma(v)$, and no two paths for
different vertices use the same edge in the same direction.

Computer search verified the conjecture for $n \le 4$ [BFH01]. For $n \ge 1$, the vertices can be
split into two sets of equal size, each of which can be routed [GT97]. For $n \ge 5$, some
permutation cannot be routed with edge-disjoint shortest paths [Lu90].

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Szymanski%27s_conjecture)
- [Sz89] Szymanski, T. H., *On the permutation capability of a circuit-switched hypercube*.
  Proc. Internat. Conf. on Parallel Processing, Vol. 1 (1989), 103-110.
- [Lu90] Lubiw, A., *Counterexample to a conjecture of Szymanski on hypercube routing*.
  Inform. Process. Lett. 35 (1990), 57-61.
- [GT97] Gu, Q.-P. and Tamaki, H., *Routing a permutation in the hypercube by two sets of edge
  disjoint paths*. J. Parallel Distrib. Comput. 44 (1997), 147-152.
- [BFH01] Baudon, O., Fertin, G. and Havel, I., *Routing permutations and 2-1 routing requests in
  the hypercube*. Discrete Appl. Math. 113 (2001), 43-58.
-/

section

open SimpleGraph

namespace SzymanskiConjecture

/-- The vertices in `A` can be routed for the permutation `σ` of the hypercube `Q_n`: there are
paths `p v` from `v` to `σ v` such that the paths of two different vertices of `A` share no
dart, that is, no edge in the same direction. -/
def RoutesOn (n : ℕ) (σ : Equiv.Perm (Fin n → Bool)) (A : Set (Fin n → Bool)) : Prop :=
  ∃ p : ∀ v, (hypercube n).Walk v (σ v), (∀ v, (p v).IsPath) ∧
    ∀ u ∈ A, ∀ v ∈ A, u ≠ v → (p u).darts.Disjoint (p v).darts

/--
**Szymanski's conjecture** [Sz89]. Every permutation of the vertices of the hypercube $Q_n$ can be
routed with paths that are edge-disjoint in the doubly directed hypercube.
-/
theorem _root_.eureka_wiki_szymanskiconjecture :
    ∀ n (σ : Equiv.Perm (Fin n → Bool)), RoutesOn n σ Set.univ := by
  sorry
