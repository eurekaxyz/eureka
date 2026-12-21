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

/-! Eureka open problem `erdos-270`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/270.lean` at 5f895c05f41b, theorem `erdos_270.variants.monotone`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 270

*References:*
- [erdosproblems.com/270](https://www.erdosproblems.com/270)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial number
  theory*. Monographies de L'Enseignement Mathematique (1980).
- [Ha75] Hansen, E. R., *A Table of Series and Products*. Prentice-Hall (1975), 87.
- [CrKo25] T. Crmarić and V. Kovač, *On the irrationality of certain super-polynomially decaying
  series*. arXiv:2504.18712 (2025).
- [Ko26] V. Kovač, [solution of the linear case](https://www.erdosproblems.com/forum/thread/270#post-7469)
  (2026).
-/

section

open Filter

namespace Erdos270

/-- The series $\sum_{n\geq 1} \frac{1}{(n+1)\cdots (n+f(n))}$, indexed from $0$. -/
noncomputable def series (f : ℕ → ℕ) : ℝ :=
  ∑' n : ℕ, (∏ i ∈ Finset.Icc (n + 2) (n + 1 + f (n + 1)), (i : ℝ))⁻¹

/--
It is still possible that this sum is always irrational if $f$ is assumed to be non-decreasing;
Crmarić and Kovač [CrKo25] show that the set of the possible values of such a sum has Lebesgue
measure zero.
-/
theorem _root_.eureka_erdos_270 :
    ∀ f : ℕ → ℕ, Monotone f → Tendsto f atTop atTop → Irrational (series f) := by
  sorry
