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

/-! Eureka open problem `erdos-679`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/679.lean` at 5f895c05f41b, theorem `erdos_679.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 679

*References:*
- [erdosproblems.com/679](https://www.erdosproblems.com/679)
- [Er79d] P. Erdős, Some unconventional problems in number theory.
  Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80.
-/

section

open Filter Real

namespace Erdos679

/--
Let $\epsilon>0$ and $\omega(n)$ count the number of distinct prime factors of $n$.
Are there infinitely many values of $n$ such that
$$\omega(n-k) < (1+\epsilon)\frac{\log k}{\log\log k}$$
for all $k<n$ which are sufficiently large depending on $\epsilon$ only?
-/
theorem _root_.eureka_erdos_679 :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∃ᶠ n : ℕ in atTop,
      ∀ k : ℕ, K < k → k < n →
        (ArithmeticFunction.cardDistinctFactors (n - k) : ℝ) <
          (1 + ε) * log k / log (log k) := by
  sorry
