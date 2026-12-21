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

/-! Eureka open problem `oeis-5479`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/5479.lean` at 5f895c05f41b, theorem `lucas_primes_ending_in_seven`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Prime Lucas numbers

The Lucas numbers satisfy $L_0=2$, $L_1=1$, and $L_{n+2}=L_{n+1}+L_n$.
OEIS A005479 lists their prime values. The predicate below records membership in that list.

*References:*
- [A005479](https://oeis.org/A005479)
- [A000032](https://oeis.org/A000032)
-/

section

namespace OeisA5479

/-- A prime that occurs as a Lucas number. -/
def A (p : ℕ) : Prop := p.Prime ∧ ∃ n, lucasNumber n = (p : ℤ)

/-- The negation of `eureka_oeis_5479`: settling the problem the other way. -/
theorem _root_.eureka_oeis_5479_false :
    ¬ (∀ p, A p → p % 10 = 7 → p = 7 ∨ p = 47 ∨ p = 2207) := by
  sorry
