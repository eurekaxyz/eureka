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

/-! Eureka open problem `erdos-663-growing-k`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/663.lean` at 5f895c05f41b, theorem `erdos_663.variants.growing_k`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 663

*References:*
- [erdosproblems.com/663](https://www.erdosproblems.com/663)
- [BEGL96] Burr, S. A., Erdős, P., Graham, R. L., and Li, W. W.-C.,
  *Complete sequences of sets of integer powers*. Acta Arith. (1996), 133–138.
- [Er97e] Erdős, Paul, *Some of my favourite unsolved problems*.
  Math. Japon. (1997), 527–537.
-/

section

namespace Erdos663

open Filter Asymptotics
open scoped BigOperators

/--
The stronger conjecture is that $q(n,k(n))<(1+o(1))\log n$ whenever
$k(n)=o(\log n)$ and $k(n)\geq 2$ for all sufficiently large $n$.
-/
theorem _root_.eureka_erdos_663_growing_k :
    ∀ k : ℕ → ℕ, (∀ᶠ n in atTop, 2 ≤ k n) →
      (fun n ↦ (k n : ℝ)) =o[atTop] (fun n ↦ Real.log n) →
        ∃ error : ℕ → ℝ, error =o[atTop] (fun _ ↦ (1 : ℝ)) ∧ ∀ᶠ n in atTop,
          let P : ℕ := ∏ i ∈ Finset.Icc 1 (k n), (n + i)
          ∃ q : ℕ, q.Prime ∧ ¬ q ∣ P ∧ (∀ p : ℕ, p.Prime → ¬ p ∣ P → q ≤ p) ∧
            (q : ℝ) < (1 + error n) * Real.log n := by
  sorry
