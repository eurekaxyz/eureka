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

/-! Eureka open problem `erdos-344`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/344.lean` at 5f895c05f41b, theorem `erdos_344.variants.sqrt_two`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 344

*References:*
- [erdosproblems.com/344](https://www.erdosproblems.com/344)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial number
  theory*. Monographies de L'Enseignement Mathematique (1980).
- [Er61b] Erdős, P., *On the representation of large integers as sums of distinct summands
  taken from a fixed set*. Acta Arith. (1961/62), 345-354.
- [Fo66] Folkman, J., *On the representation of integers as sums of distinct terms from a
  fixed sequence*. Canadian J. Math. 18 (1966), 643-655.
- [SzVu06] Szemerédi, E. and Vu, V., *Long arithmetic progressions in sumsets: thresholds and
  bounds*. J. Amer. Math. Soc. 19 (2006), 119-169.
- [SzVu06b] Szemerédi, E. and Vu, V., *Finite and infinite arithmetic progressions in sumsets*.
  Ann. of Math. 163 (2006), 1-35.
-/

section

open Filter

namespace Erdos344

/-- The negation of `eureka_erdos_344`: settling the problem the other way. -/
theorem _root_.eureka_erdos_344_false :
    ¬ (∀ A : Set ℕ, (∀ᶠ N : ℕ in atTop, Real.sqrt (2 * N) ≤ A.countUpTo N) →
      IsSubcomplete A) := by
  sorry
