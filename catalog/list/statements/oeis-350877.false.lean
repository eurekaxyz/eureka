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

/-! Eureka open problem `oeis-350877`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/350877.lean` at 5f895c05f41b, theorem `every_positive_integer_occurs`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Sisyphus sequence

The Sisyphus sequence starts at $a(1)=1$. An even current value is halved. An odd current
value is increased by the next prime, using prime addends in increasing order. Terms may repeat.
We extend the official one-based sequence by $a(0)=0$.

*References:*
- [A350877](https://oeis.org/A350877)
-/

section

namespace OeisA350877

/-- A finite interval containing the least prime greater than $n$. -/
def primeCandidates (n : ℕ) : Finset ℕ :=
  (Finset.range (2 * n + 3)).filter fun p => n < p ∧ p.Prime

/-- Bertrand's postulate supplies a prime in the search interval. -/
theorem prime_candidates_nonempty (n : ℕ) : (primeCandidates n).Nonempty := by
  obtain ⟨p, hp, hnp, hbound⟩ :=
    Nat.exists_prime_lt_and_le_two_mul (n + 1) (by omega)
  refine ⟨p, ?_⟩
  simp only [primeCandidates, Finset.mem_filter, Finset.mem_range]
  exact ⟨by omega, by omega, hp⟩

/-- The least prime strictly greater than $n$, computed by a finite search. -/
def nextPrime (n : ℕ) : ℕ :=
  (primeCandidates n).min' (prime_candidates_nonempty n)

/-- The current value and the most recent prime used as an addend. -/
structure State where
  current : ℕ
  lastPrime : ℕ
  deriving DecidableEq

/-- Halve an even value; otherwise add the next prime and record that addend. -/
def step (s : State) : State :=
  if s.current % 2 = 0 then
    ⟨s.current / 2, s.lastPrime⟩
  else
    let p := nextPrime s.lastPrime
    ⟨s.current + p, p⟩

/-- The state after $n$ transitions. The initial last addend is set to one. -/
def state : ℕ → State
  | 0 => ⟨1, 1⟩
  | n + 1 => step (state n)

/-- The Sisyphus sequence, with its official one-based indexing and the extension $a(0)=0$. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => (state n).current

/-- The negation of `eureka_oeis_350877`: settling the problem the other way. -/
theorem _root_.eureka_oeis_350877_false :
    ¬ (∀ m : ℕ, 0 < m → ∃ n : ℕ, 1 ≤ n ∧ a n = m) := by
  sorry
