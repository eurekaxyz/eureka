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

/-! Eureka open problem `oeis-64413`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/64413.lean` at 5f895c05f41b, theorem `above_diagonal_density`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The EKG sequence

The EKG sequence starts with $1,2$. Each subsequent term is the least unused positive integer
sharing a factor greater than one with the preceding term. We use the official indexing from
one and extend the sequence by $a(0)=0$.

*References:*
- [OEIS A064413](https://oeis.org/A064413)
- J. C. Lagarias, E. M. Rains and N. J. A. Sloane,
  [The EKG Sequence](https://arxiv.org/abs/math/0204011)
- [Official initial terms](https://oeis.org/A064413/b064413.txt)
-/

section

namespace OeisA64413

/-- The values already used and the current term, which is at least two. -/
structure State where
  used : Finset ℕ
  current : ℕ
  current_gt_one : 1 < current

/-- An unused positive integer sharing a nontrivial factor with the current term. -/
def Admissible (s : State) (m : ℕ) : Prop :=
  1 < m ∧ m ∉ s.used ∧ 1 < Nat.gcd m s.current

instance (s : State) (m : ℕ) : Decidable (Admissible s m) :=
  inferInstanceAs (Decidable (1 < m ∧ m ∉ s.used ∧ 1 < Nat.gcd m s.current))

/-- A bound containing a fresh multiple of the current term. -/
def searchBound (s : State) : ℕ :=
  s.current * (s.used.sup id + 1)

/-- The admissible values at most the search bound. -/
def candidates (s : State) : Finset ℕ :=
  (Finset.range (searchBound s + 1)).filter (Admissible s)

/-- A fresh multiple proves that the finite search always has a candidate. -/
theorem candidates_nonempty (s : State) : (candidates s).Nonempty := by
  have hcur := s.current_gt_one
  have hmul : 2 * (s.used.sup id + 1) ≤ searchBound s := by
    exact Nat.mul_le_mul_right _ (by omega : 2 ≤ s.current)
  have hbound : s.used.sup id < searchBound s := by
    omega
  have hlarge : 1 < searchBound s := by
    omega
  have hfresh : searchBound s ∉ s.used := by
    intro hmem
    have hle : searchBound s ≤ s.used.sup id := Finset.le_sup (f := id) hmem
    omega
  refine ⟨searchBound s, Finset.mem_filter.mpr ⟨?_, hlarge, hfresh, ?_⟩⟩
  · exact Finset.mem_range.mpr (Nat.lt_succ_self _)
  · simpa [searchBound, Nat.mul_comm] using hcur

/-- The least admissible next value. -/
def next (s : State) : ℕ :=
  (candidates s).min' (candidates_nonempty s)

/-- The chosen value is unused and shares a nontrivial factor with the current term. -/
theorem next_admissible (s : State) : Admissible s (next s) :=
  (Finset.mem_filter.mp (Finset.min'_mem (candidates s) (candidates_nonempty s))).2

/-- Append the least unused value with a common factor greater than one. -/
def step (s : State) : State where
  used := insert (next s) s.used
  current := next s
  current_gt_one := (next_admissible s).1

/-- The state after the first $n+2$ official terms. -/
def state : ℕ → State
  | 0 => ⟨{1, 2}, 2, by decide⟩
  | n + 1 => step (state n)

/-- The EKG sequence with its official one-based indexing. -/
def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => (state n).current

/-- The number of official indices through $n$ whose term lies strictly above the diagonal. -/
def aboveDiagonalCount (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).filter (fun k => k < a k)).card

/-- OEIS quotes Thomas Ordowski's conjecture:
"Conjecture: lim #(a_n > n) / n = 1, i.e., #(a_n > n) ~ n."
Thus $\#\{1\le k\le n : a(k)>k\}/n \to 1$. -/
theorem _root_.eureka_oeis_64413 :
    Filter.Tendsto (fun n : ℕ => (aboveDiagonalCount n : ℝ) / (n : ℝ))
      Filter.atTop (nhds 1) := by
  sorry
