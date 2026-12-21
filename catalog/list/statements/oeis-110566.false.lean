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

/-! Eureka open problem `oeis-110566`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/110566.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# $a(n) = \operatorname{lcm}\{1,2,\dots,n\}/\operatorname{denom}(H(n))$

*References:*
- [A110566](https://oeis.org/A110566)
-/

section

namespace OeisA110566

open Nat Finset Rat

/--
The primary defining sequence `a`.
$a(n) = \frac{\operatorname{lcm}_{k=1}^n k}{\operatorname{den}(H_n)}$
-/
def a (n : ℕ) : ℕ :=
  (Icc 1 n).lcm id / (harmonic n).den

/-- The negation of `eureka_oeis_110566`: settling the problem the other way. -/
theorem _root_.eureka_oeis_110566_false :
    ¬ (∀ m : ℕ, Odd m → ∃ n > 0, a n = m) := by
  sorry
