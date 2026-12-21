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

/-! Eureka open problem `erdos-910-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/910.lean` at 5f895c05f41b, theorem `erdos_910.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 910

*References:*
- [erdosproblems.com/910](https://www.erdosproblems.com/910)
- [Er82e] Erdős, Paul, *Some of my favourite problems which recently have been solved*. (1982),
  59--79. [PDF](https://www.renyi.hu/~p_erdos/1982-33.pdf)
- [Er44] Erdős, P., *Some remarks on connected sets*. Bull. Amer. Math. Soc. 50 (1944), 442-446.
  [PDF](https://www.renyi.hu/~p_erdos/1944-06.pdf)
- [Ru58] Rudin, M. E., *A connected subset of the plane*. Fund. Math. 46 (1958), 15-24.
-/

section

open scoped Cardinal

namespace Erdos910

/-- The negation of `eureka_erdos_910_parts_ii`: settling the problem the other way. -/
theorem _root_.eureka_erdos_910_parts_ii_false :
    ¬ (∀ (n : ℕ) (X : Set (EuclideanSpace ℝ (Fin n))), IsConnected X →
      1 < smallInductiveDimension X →
      𝔠 < Cardinal.mk {Y : Set (EuclideanSpace ℝ (Fin n)) |
        Y ⊆ X ∧ IsConnected Y ∧ Y.Nontrivial}) := by
  sorry
