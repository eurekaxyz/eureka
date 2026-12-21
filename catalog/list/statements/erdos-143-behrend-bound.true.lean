/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-143-behrend-bound`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/143.lean` at 5f895c05f41b, theorem `erdos_143.variants.behrend_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 143

*References:*
- [erdosproblems.com/143](https://www.erdosproblems.com/143)
- [Be35] Behrend, F., *On sequences of numbers not divisible one by another*. J. London Math. Soc.
  (1935), 42-44.
- [KLL25] Koukoulopoulos, D., Lamzouri, Y. and Lichtman, J. D., *Erdős's integer dilation
  approximation problem and GCD graphs*. [arXiv:2502.09539](https://arxiv.org/abs/2502.09539)
  (2025).
-/

section

open Filter Finset
open scoped Topology

namespace Erdos143

/--
Let $A \subseteq (1, \infty)$ be a countably infinite set such that for all $x\neq y\in A$ and
integers $k \geq 1$ we have $|kx - y| \geq 1$.
-/
def WellSeparatedSet (A : Set ℝ) : Prop :=
  (A ⊆ (Set.Ioi (1 : ℝ))) ∧ Set.Infinite A ∧ Set.Countable A ∧
  (∀ x ∈ A, ∀ y ∈ A, x ≠ y → (∀ k ≥ (1 : ℕ), 1 ≤ |k * x - y|))

/--
Over the years Erdős asked for various different quantitative estimates, for example
$$
\liminf \frac{\lvert A\cap [1,x]\rvert}{x}=0
$$
or even (motivated by Behrend's bound [Be35])
$$
\sum_{\substack{x < n \\ x \in A}} \frac{1}{x} \ll \frac{\log x}{\sqrt{\log\log x}}.
$$

The variable $x$ on the right-hand side is read as $n$.
-/
theorem _root_.eureka_erdos_143_behrend_bound :
    ∀ (A : Set ℝ), WellSeparatedSet A →
    (fun n : ℕ ↦ ∑ᶠ x ∈ A ∩ Set.Iio (n : ℝ), 1 / x) =O[atTop]
      (fun n : ℕ ↦ Real.log n / Real.sqrt (Real.log (Real.log n))) := by
  sorry
