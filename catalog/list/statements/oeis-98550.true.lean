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

/-! Eureka open problem `oeis-98550`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/98550.lean` at 5f895c05f41b, theorem `below_diagonal_density`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Yellowstone permutation

The Yellowstone permutation starts with $1,2,3$. Each subsequent term is the least unused
positive integer coprime to the preceding term and sharing a factor greater than one with the
term before that. We use the official indexing from one and extend the sequence by $a(0)=0$.

*References:*
- [OEIS A098550](https://oeis.org/A098550)
- D. L. Applegate et al., [The Yellowstone Permutation](https://arxiv.org/abs/1501.01669)
- [Official initial terms](https://oeis.org/A098550/b098550.txt)
-/

section

namespace OeisA98550

/-- The used values and the last two terms, which are coprime and greater than one. -/
structure State where
  used : Finset ℕ
  older : ℕ
  current : ℕ
  older_gt_one : 1 < older
  current_gt_one : 1 < current
  current_mem : current ∈ used
  coprime : Nat.Coprime older current

/-- An unused value sharing a factor with the older term and coprime to the current one. -/
def Admissible (s : State) (m : ℕ) : Prop :=
  1 < m ∧ m ∉ s.used ∧ 1 < Nat.gcd m s.older ∧ Nat.Coprime m s.current

instance (s : State) (m : ℕ) : Decidable (Admissible s m) :=
  inferInstanceAs (Decidable
    (1 < m ∧ m ∉ s.used ∧ 1 < Nat.gcd m s.older ∧ Nat.Coprime m s.current))

/-- Bertrand's postulate bounds a fresh prime multiplier of the older term. -/
def searchBound (s : State) : ℕ :=
  2 * s.older * (s.used.sup id + 1)

/-- The admissible values at most the search bound. -/
def candidates (s : State) : Finset ℕ :=
  (Finset.range (searchBound s + 1)).filter (Admissible s)

/-- A sufficiently large prime multiplier gives a fresh admissible value within the bound. -/
theorem candidates_nonempty (s : State) : (candidates s).Nonempty := by
  obtain ⟨p, hp, hpgt, hple⟩ :=
    Nat.exists_prime_lt_and_le_two_mul (s.used.sup id + 1) (by omega)
  have hold := s.older_gt_one
  have hcur := s.current_gt_one
  have hcurle : s.current ≤ s.used.sup id := Finset.le_sup (f := id) s.current_mem
  have hpcoprime : Nat.Coprime p s.current :=
    hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))
  have hbound : s.older * p ≤ searchBound s := by
    simpa [searchBound, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using
      Nat.mul_le_mul_left s.older hple
  have hp_le_mul : p ≤ s.older * p := by
    simpa using Nat.mul_le_mul_right p (by omega : 1 ≤ s.older)
  have hlarge : s.used.sup id < s.older * p := by omega
  have hfresh : s.older * p ∉ s.used := by
    intro hmem
    have hle : s.older * p ≤ s.used.sup id := Finset.le_sup (f := id) hmem
    omega
  refine ⟨s.older * p, Finset.mem_filter.mpr ⟨?_, ?_, hfresh, ?_, ?_⟩⟩
  · exact Finset.mem_range.mpr (by omega)
  · have hpone := hp.one_lt
    omega
  · simpa [Nat.mul_comm] using hold
  · exact s.coprime.mul_left hpcoprime

/-- The least unused value satisfying the two gcd conditions. -/
def next (s : State) : ℕ :=
  (candidates s).min' (candidates_nonempty s)

/-- The next value is unused and has exactly the required coprimality properties. -/
theorem next_admissible (s : State) : Admissible s (next s) :=
  (Finset.mem_filter.mp (Finset.min'_mem (candidates s) (candidates_nonempty s))).2

/-- Advance the two-term history after selecting the least admissible value. -/
def step (s : State) : State where
  used := insert (next s) s.used
  older := s.current
  current := next s
  older_gt_one := s.current_gt_one
  current_gt_one := (next_admissible s).1
  current_mem := Finset.mem_insert_self _ _
  coprime := (next_admissible s).2.2.2.symm

/-- The state after the first $n+3$ official terms. -/
def state : ℕ → State
  | 0 => ⟨{1, 2, 3}, 2, 3, by decide, by decide, by decide, by decide⟩
  | n + 1 => step (state n)

/-- The Yellowstone permutation with its official one-based indexing. -/
def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | n + 3 => (state n).current

/-- The number of official indices through $n$ whose term is at or below the diagonal. -/
def belowDiagonalCount (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).filter (fun k => a k ≤ k)).card

/-- OEIS Conjecture 6 states:
"6. The value of |{k=1,..,n: a(k)<=k}|/n tends to 1/2."
Thus $\#\{1\le k\le n : a(k)\le k\}/n \to 1/2$, including fixed points. -/
theorem _root_.eureka_oeis_98550 :
    Filter.Tendsto (fun n : ℕ => (belowDiagonalCount n : ℝ) / (n : ℝ))
      Filter.atTop (nhds (1 / 2 : ℝ)) := by
  sorry
