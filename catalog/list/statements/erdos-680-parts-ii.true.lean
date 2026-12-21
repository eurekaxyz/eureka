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

/-! Eureka open problem `erdos-680-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/680.lean` at 5f895c05f41b, theorem `erdos_680.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 680

*Reference:* [erdosproblems.com/680](https://www.erdosproblems.com/680)
-/

section


namespace Erdos680

open Real

/--
Can one prove this is false if we replace $k^2+1$ by $e^{(1+\epsilon)\sqrt{k}}+C_\epsilon$, for all
$\epsilon>0$, where $C_\epsilon>0$ is some constant?
-/
theorem _root_.eureka_erdos_680_parts_ii :
    ∀ ε > 0, ∃ C > 0,
    ¬ ∀ᶠ (n : ℕ) in Filter.atTop, ∃ k ≠ 0,
    Nat.minFac (n + k) > exp ((1 + ε) * √k) + C := by
  sorry
