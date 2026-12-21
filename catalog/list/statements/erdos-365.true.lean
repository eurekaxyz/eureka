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

/-! Eureka open problem `erdos-365`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/365.lean` at 5f895c05f41b, theorem `erdos_365.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 365

*References:*
- [erdosproblems.com/365](https://www.erdosproblems.com/365)
- [Go70] Golomb, S. W., *Powerful numbers*. Amer. Math. Monthly (1970), 848-855.
- [Gu04] Guy, R. K., *Unsolved problems in number theory* (2004), Problem B16.
- [Wa76] Walker, D. T., *Consecutive integer pairs of powerful numbers and related
  Diophantine equations*. Fibonacci Quart. (1976), 111-116.
-/

section

namespace Erdos365

/-- Is the number of positive $n\leq x$ such that $n$ and $n+1$ are both powerful bounded
by $(\log x)^{O(1)}$? -/
theorem _root_.eureka_erdos_365 :
    ∃ C : ℝ, 0 < C ∧ ∃ k : ℕ, ∀ᶠ x : ℕ in Filter.atTop,
      ({n : ℕ | 0 < n ∧ n ≤ x ∧ Nat.Powerful n ∧ Nat.Powerful (n + 1)}.ncard : ℝ) ≤
        C * (Real.log x) ^ k := by
  sorry
