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

/-! Eureka open problem `oeis-113258`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/113258.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ascending descending base exponent transform of factorials

*References:*
- [A113258](https://oeis.org/A113258)
-/

section

namespace OeisA113258

open Nat

/--
The primary defining sequence `a`.
$a(n)$ is the ascending descending base exponent transform of factorials.
$$a(n) = \sum_{i = 1}^n (i!) ^ {(n-i+1)!}$$
-/
def a (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range n, (i + 1)! ^ (n - i)!

/-- The negation of `eureka_oeis_113258`: settling the problem the other way. -/
theorem _root_.eureka_oeis_113258_false :
    ¬ (∃ n > 4, ∃ b > 1, ∃ e > 1, a n = b ^ e) := by
  sorry
