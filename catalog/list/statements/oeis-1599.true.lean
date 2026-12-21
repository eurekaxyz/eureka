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

/-! Eureka open problem `oeis-1599`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/1599.lean` at 5f895c05f41b, theorem `eq_one_of_odd_of_a`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ore's harmonic numbers

A001599 lists the positive integers whose positive divisors have an integral harmonic mean.
Equivalently, $n$ belongs to the sequence when
$\sigma_1(n) \mid n\sigma_0(n)$, where $\sigma_1(n)$ is the sum of the divisors of $n$ and
$\sigma_0(n)$ is their number.

*References:*
- [A001599](https://oeis.org/A001599)
-/

section

namespace OeisA1599

open scoped ArithmeticFunction.sigma

/-- A positive integer $n$ belongs to A001599 when
$\sigma_1(n) \mid n\sigma_0(n)$. -/
def A (n : ℕ) : Prop :=
  0 < n ∧ σ 1 n ∣ n * σ 0 n

/--
"Ore conjectured that 1 is the only odd harmonic number."

*Reference:* [A001599](https://oeis.org/A001599)
-/
theorem _root_.eureka_oeis_1599 {n : ℕ} (hn : A n) (hodd : Odd n) :
    n = 1 := by
  sorry
