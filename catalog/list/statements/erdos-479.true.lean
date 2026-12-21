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

/-! Eureka open problem `erdos-479`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/479.lean` at 5f895c05f41b, theorem `erdos_479`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 479

*References:*
- [erdosproblems.com/479](https://www.erdosproblems.com/479)
- [McD90] W. L. McDaniel, *The existence of solutions of the generalized pseudoprime congruence
  $a^{f(n)} \equiv b^{f(n)} \pmod{n}$*, Colloq. Math. 59 (1990), 177-190.
-/

section

namespace Erdos479

/--
Is it true that, for every integer $k\neq 1$, there are infinitely many $n$ such that
$2^n\equiv k\pmod{n}$?
-/
theorem _root_.eureka_erdos_479 :
    ∀ᵉ (k : ℤ) (k ≠ 1),
    { n : ℕ | (2 : ℤ) ^ n ≡ k [ZMOD (n : ℤ)] }.Infinite := by
  sorry
