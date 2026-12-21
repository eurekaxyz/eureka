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

/-! Eureka open problem `oeis-354846`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/354846.lean` at 5f895c05f41b, theorem `prime_after_deleting_reduced_residue`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# A prime after deleting one reduced residue

For a composite integer $k$, sum all the integers from $1$ to $k-1$ that are coprime to $k$,
except for one chosen term. Count the choices that give a prime sum. OEIS A354846 gives the
least composite $k$ with exactly $n$ such choices, or $-1$ if there is no such $k$.

*References:*
- [OEIS A354846](https://oeis.org/A354846)
-/

section

namespace OeisA354846

open scoped BigOperators

/-- The integers $r$ with $1\le r<k$ that are coprime to $k$. -/
def residues (k : ℕ) : Finset ℕ :=
  (Finset.Ico 1 k).filter fun r => r.Coprime k

/-- The number of prime sums obtained by deleting one reduced residue. -/
def primeSumCount (k : ℕ) : ℕ :=
  ((residues k).filter fun r => (∑ t ∈ (residues k).erase r, t).Prime).card

/-- The least composite $k$ with exactly $n$ prime sums, or $-1$ if none exists. -/
noncomputable def a (n : ℕ) : ℤ := by
  classical
  exact if h : ∃ k, Nat.Composite k ∧ primeSumCount k = n then (Nat.find h : ℤ) else -1

/-- The negation of `eureka_oeis_354846`: settling the problem the other way. -/
theorem _root_.eureka_oeis_354846_false :
    ¬ (∀ k : ℕ, Nat.Composite k → 0 < primeSumCount k) := by
  sorry
