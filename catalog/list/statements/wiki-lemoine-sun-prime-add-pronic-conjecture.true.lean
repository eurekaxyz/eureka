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

/-! Eureka open problem `wiki-lemoine-sun-prime-add-pronic-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/Lemoine.lean` at 5f895c05f41b, theorem `sun_prime_add_pronic_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Lemoine's conjectures and variants

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/%C3%89mile_Lemoine#Lemoine's_conjecture_and_extensions)
- [Ki85] Kiltinen, J. and Young P. (1985). Goldbach, Lemoine, and a Know/Don't Know Problem.
- [Su08] Z.-W. Sun, *On sums of primes and triangular numbers*, J. Comb. Number Theory **1**
  (2009), 65–76 (arXiv:0803.3737).
-/

section

namespace Lemoine

def OddPrime (n : ℕ) : Prop :=
  n ≠ 2 ∧ n.Prime

/-- `IsLemoineSum n` holds when `n = p + 2q` for some prime numbers `p` and `q`. -/
def IsLemoineSum (n : ℕ) : Prop :=
  ∃ (p q : ℕ), p.Prime ∧ q.Prime ∧ p + 2 * q = n

/-- **Zhi-Wei Sun's prime-plus-pronic conjecture (2008):** Every odd integer $n > 3$ can be written
as $p + m(m + 1)$ for some prime $p$ and some positive integer $m$ (equivalently, $p + 2 T_m$ where
$T_m = m(m + 1)/2 > 0$ is a positive triangular number). -/
theorem _root_.eureka_wiki_lemoine_sun_prime_add_pronic_conjecture (n : ℕ) (hn : 3 < n) (odd : Odd n) :
    ∃ p m : ℕ, p.Prime ∧ 0 < m ∧ p + m * (m + 1) = n := by
  sorry
