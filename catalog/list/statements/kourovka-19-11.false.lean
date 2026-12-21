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

/-! Eureka open problem `kourovka-19-11`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/19_11.lean` at 5f895c05f41b, theorem `kourovka_19_11`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 19.11

by E. Bertram

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v51), Problem 19.11.

- [Py92] L. Pyber, *Finite groups have many conjugacy classes*,
  J. London Math. Soc. (2), 46, no. 2 (1992), 239–249.
- [BMT17] B. Baumeister, A. Maróti and H. P. Tong-Viet, *Finite groups have more conjugacy
  classes*, Forum Math., 29, no. 2 (2017), 259–275.
-/

section

namespace Kourovka.«19.11»

/-- The negation of `eureka_kourovka_19_11`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_19_11_false :
    ¬ (∃ c : ℝ, 0 < c ∧ ∀ (G : Type) (_ : Group G), Finite G →
      c * Real.logb 2 (Nat.card G : ℝ) ≤ (Nat.card (ConjClasses G) : ℝ)) := by
  sorry
