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

/-! Eureka open problem `wiki-zarembaconjecture-hensley-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/ZarembaConjecture.lean` at 5f895c05f41b, theorem `hensley_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Zaremba's conjecture

*Reference:* [Wikipedia](https://en.wikipedia.org/wiki/Zaremba%27s_conjecture)
-/

section

namespace ZarembaConjecture

/-- The finite list of partial quotients in the simple continued fraction expansion of a
positive rational `a / d`. -/
def partialQuotients : ℕ → ℕ → List ℕ
  | _, 0 => []
  | a, d + 1 => a / (d + 1) :: partialQuotients (d + 1) (a % (d + 1))
termination_by _ d => d
decreasing_by exact Nat.mod_lt _ (Nat.succ_pos _)

/-- The maximum partial quotient of `a / d`, taking the value `0` when `d = 0`. -/
def maxPartialQuotient (a d : ℕ) : ℕ := (partialQuotients a d).toFinset.sup id

/-- The residues `a < d` that are coprime to `d`. -/
def coprimeResidues (d : ℕ) : Finset ℕ := {a ∈ Finset.range d | d.Coprime a}

/-- The least possible value, over coprime numerators `a < d`, of the maximum partial
quotient in the continued fraction of `a / d`. -/
def minMaxPartialQuotient (d : ℕ) : ℕ :=
  ((coprimeResidues d).image fun a ↦ maxPartialQuotient a d).min.untopD 0

/-- The supremum of the optimal bounds over all denominators. -/
noncomputable def maxMinMaxPartialQuotient : ℕ∞ :=
  ⨆ d, (minMaxPartialQuotient d : ℕ∞)

/--
Hensley's conjecture states that for every sufficiently large denominator `d`,
the smallest possible maximum partial quotient is exactly `2`. It suffices to find
`0 < a < d` coprime to `d` with all partial quotients at most `2`, since the last
quotient in the canonical continued fraction of `a / d` is always at least `2`.
-/
theorem _root_.eureka_wiki_zarembaconjecture_hensley_conjecture :
    ∃ D : ℕ, (⨆ d ≥ D, minMaxPartialQuotient d) = 2 := by
  sorry
