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

/-! Eureka open problem `erdos-59-big-o`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/59.lean` at 5f895c05f41b, theorem `erdos_59.variants.big_o`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 59

*References:*
- [erdosproblems.com/59](https://www.erdosproblems.com/59)
- [EFR86] Erdős, P., Frankl, P. and Rödl, V., *The asymptotic number of graphs not containing a
  fixed subgraph and a problem for hypergraphs having no exponent*. Graphs Combin. (1986),
  113-121.
- [MoSa16] Morris, R. and Saxton, D., *The number of $C_{2\ell}$-free graphs*. Adv. Math. (2016),
  534-580. [arXiv:1309.2927](https://arxiv.org/abs/1309.2927)
- [Va99] Various, *Some of Paul's favorite problems*. Booklet produced for the conference "Paul
  Erdős and his mathematics", Budapest, July 1999 (1999).
- [Ya26] Yang, Tianchi, *The number of $C_4$-free graphs* (2026).
  [arXiv:2610.39595](https://arxiv.org/abs/2610.39595)
-/

section

open Filter SimpleGraph

namespace Erdos59

/-- `numFree H n` is the number of labelled graphs on the vertex set `Fin n` which do not
contain `H` as a subgraph. -/
noncomputable def numFree {k : ℕ} (H : SimpleGraph (Fin k)) (n : ℕ) : ℕ :=
  {G : SimpleGraph (Fin n) | H.Free G}.ncard

/--
It is still possible (and conjectured by Morris and Saxton) that the weaker bound of
$$2^{O(\mathrm{ex}(n;G))}$$
holds for all $G$ containing a cycle.
-/
theorem _root_.eureka_erdos_59_big_o :
    ∀ (k : ℕ) (H : SimpleGraph (Fin k)), ¬ H.IsAcyclic →
      ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop,
        (numFree H n : ℝ) ≤ (2 : ℝ) ^ (C * (extremalNumber n H : ℝ)) := by
  sorry
