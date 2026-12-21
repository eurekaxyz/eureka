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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-125-zero-lower-positive-upper-density`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/125.lean` at 5f895c05f41b, theorem `erdos_125.variants.zero_lower_positive_upper_density`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 125

*Reference:* [erdosproblems.com/125](https://www.erdosproblems.com/125)

There are four possibilities for the density of $A+B$:
1. $A+B$ has zero upper and lower density (and hence also zero density).
2. $A+B$ has zero lower density, but positive upper density (and hence no density).
3. $A+B$ has positive upper and lower density that are equal (and hence positive density).
4. $A+B$ has positive upper and lower density that are unequal (and hence no density).
-/

section

open Nat Pointwise

namespace Erdos125

set_option quotPrecheck false

/--
Let $A$ be the set of integers which have only the digits $0, 1$ when written base 3,
-/
local notation "A" => { x : ℕ | (digits 3 x).toFinset ⊆ {0, 1} }
/--
and $B$ be the set of integers which have only the digits $0, 1$ when written base 4.
-/
local notation "B" => { x : ℕ | (digits 4 x).toFinset ⊆ {0, 1} }


/-
There are four possibilities for the density of $A+B$:
1. $A+B$ has zero upper and lower density (and hence also zero density).
2. $A+B$ has zero lower density, but positive upper density (and hence no density).
3. $A+B$ has positive upper and lower density that are equal (and hence positive density).
4. $A+B$ has positive upper and lower density that are unequal (and hence no density).
-/

/-- The negation of `eureka_erdos_125_zero_lower_positive_upper_density`: settling the problem the other way. -/
theorem _root_.eureka_erdos_125_zero_lower_positive_upper_density_false :
    ¬ ((A + B).lowerDensity = 0 ∧ 0 < (A + B).upperDensity) := by
  sorry
