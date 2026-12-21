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

/-! Eureka open problem `oeis-105720`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/105720.lean` at 5f895c05f41b, theorem `conjecture.variants.infinitely_many_squares`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Triangular matchstick numbers in the class of prime numbers

$a(n) = \sum_{k = n}^{2n} p_k$, where $p_k$ is the $k$-th prime.

*References:*
- [A105720](https://oeis.org/A105720)
-/

section

namespace OeisA105720

open Nat Finset

/--
The primary defining sequence `a`.
$a(n)$ is the sum of primes from the $n$-th prime to the $2n$-th prime, with $p_1=2$.
For $n=0$, we define $a(0) = 0$.
-/
noncomputable def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else ∑ i ∈ Ico (n - 1) (2 * n), Nat.nth Nat.Prime i

lemma nth_prime_five : Nat.nth Nat.Prime 5 = 13 := by
  have h1 : Nat.count Nat.Prime 13 = 5 := by decide
  have h2 : (13).Prime := by decide
  have h3 := Nat.nth_count h2
  rwa [h1] at h3

lemma nth_prime_six : Nat.nth Nat.Prime 6 = 17 := by
  have h1 : Nat.count Nat.Prime 17 = 6 := by decide
  have h2 : (17).Prime := by decide
  have h3 := Nat.nth_count h2
  rwa [h1] at h3

lemma nth_prime_seven : Nat.nth Nat.Prime 7 = 19 := by
  have h1 : Nat.count Nat.Prime 19 = 7 := by decide
  have h2 : (19).Prime := by decide
  have h3 := Nat.nth_count h2
  rwa [h1] at h3

macro "eval_a" : tactic => `(tactic| (
  repeat rw [Finset.sum_Ico_succ_top (by decide)]
  simp only [Finset.Ico_self, Finset.sum_empty, zero_add, add_zero]
  simp only [Nat.nth_prime_zero_eq_two, Nat.nth_prime_one_eq_three,
    Nat.nth_prime_two_eq_five, Nat.nth_prime_three_eq_seven,
    Nat.nth_prime_four_eq_eleven, nth_prime_five, nth_prime_six, nth_prime_seven]
  try rfl
))

/--
Are there infinitely many $n$ such that $a(n)$ is a square?
Heuristically $a(n) \approx 1.5 n^2 \log n$, so the expected number of squares up to $N$ grows like
$\sqrt{\log N}$.
-/
theorem _root_.eureka_oeis_105720 :
    Set.Infinite {n : ℕ | IsSquare (a n)} := by
  sorry
