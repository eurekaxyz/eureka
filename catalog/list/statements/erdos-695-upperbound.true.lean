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

/-! Eureka open problem `erdos-695-upperbound`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/695.lean` at 5f895c05f41b, theorem `erdos_695.variants.upperBound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 695
*Reference:* [erdosproblems.com/695](https://www.erdosproblems.com/695)
-/

section

open Filter Finset Real

namespace Erdos695

/--
Is there a sequence of primes $q_1 < q_2 < \cdots$ satisfying $q_{i + 1} \equiv 1 \pmod{q_i}$ for
every $i$ and
$$
q_k \leq \exp(k (\log k)^{1 + o(1)})
$$
for all sufficiently large $k$?
-/
theorem _root_.eureka_erdos_695_upperbound :
    ∃ q : ℕ → ℕ,
      StrictMono q ∧
      (∀ i, (q i).Prime) ∧
      (∀ i, q (i + 1) % q i = 1) ∧
      ∃ o : ℕ → ℝ,
        (o =o[atTop] (1 : ℕ → ℝ)) ∧
                                                                        
        ∀ᶠ k in atTop, q k ≤ exp ((k + 1) * log (k + 1) ^ (1 + o k)) := by
  sorry
