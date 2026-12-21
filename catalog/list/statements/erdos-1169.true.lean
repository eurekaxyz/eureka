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

/-! Eureka open problem `erdos-1169`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1169.lean` at 5f895c05f41b, theorem `erdos_1169`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1169

*Reference:* [erdosproblems.com/1169](https://www.erdosproblems.com/1169)

*References:*
- [Ha71] Hajnal, A. *A negative partition relation.* Proc. Nat. Acad. Sci. U.S.A. 68 (1971),
  pp. 142–144.
-/

section

open Cardinal Ordinal
open scoped Cardinal

namespace Erdos1169

universe u

/- ### The main open problem -/

/--
Is it true that $\omega_1^2 \not\to (\omega_1^2, 3)^2$?

A problem of Erdős and Hajnal. Hajnal [Ha71] proved this assuming the continuum hypothesis.
The source's displayed relation has blue target $3$; its introductory $k$ does not occur
in that relation. See also [erdosproblems.com/592](https://www.erdosproblems.com/592).
-/
theorem _root_.eureka_erdos_1169 :
    ¬ OrdinalRamsey ((ω_ 1) ^ (2 : ℕ)) ((ω_ 1) ^ (2 : ℕ)) (3 : Ordinal) := by
  sorry
