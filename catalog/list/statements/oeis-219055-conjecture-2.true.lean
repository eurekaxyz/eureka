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

/-! Eureka open problem `oeis-219055-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/219055.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Representations of $n$ using prime pairs with prime gaps of $6$

Number of ways to write $n = p + q(3 - (-1)^n)/2$ with $p > q$ and $p, q, p - 6, q + 6$ all prime.

*References:*
- [A219055](https://oeis.org/A219055)
-/

section

namespace OeisA219055

/-- Number of ways to write $n = p + q(3 - (-1)^n)/2$ with $p > q$ and $p, q, p - 6, q + 6$ all
prime. -/
def a (n : ℕ) : ℕ :=
  (Finset.range n).filter (fun q : ℕ =>
    ((1 + n % 2) + 1) * q < n ∧
    q.Prime ∧
    (q + 6).Prime ∧
    (n - (1 + n % 2) * q).Prime ∧
    (n - (1 + n % 2) * q - 6).Prime
  ) |>.card

/--
Conjecture: For any two multiples $d_1$ and $d_2$ of
$6$, all sufficiently large integers $n$ can be written as $p + q(3 - (-1)^n)/2$ with $p > q$ and
$p, q, p - d_1, q + d_2$ all prime.
- _Zhi-Wei Sun_
-/
theorem _root_.eureka_oeis_219055_conjecture_2 (d₁ d₂ : ℤ) (hd₁ : 6 ∣ d₁) (hd₂ : 6 ∣ d₂) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∃ p q p' q' : ℕ, q < p ∧ p.Prime ∧ q.Prime ∧ p'.Prime ∧ q'.Prime ∧
        (p : ℤ) - d₁ = p' ∧ (q : ℤ) + d₂ = q' ∧ n = p + (1 + n % 2) * q := by
  sorry
