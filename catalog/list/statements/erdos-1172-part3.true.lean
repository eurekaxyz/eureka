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

/-! Eureka open problem `erdos-1172-part3`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1172.lean` at 5f895c05f41b, theorem `erdos_1172.part3`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1172

*References:*
- [erdosproblems.com/1172](https://www.erdosproblems.com/1172)
- [ErRa56] Erdős, P. and Rado, R., *A partition calculus in set theory*.
  Bull. Amer. Math. Soc. (1956), 427–489.

This file states the three partition questions under GCH. The fourth question asks for
consistency with GCH and is not included here.
-/

section

open Cardinal Ordinal

namespace Erdos1172

/--
**Erdős–Hajnal Problem 1172, Part 3.** Does GCH imply
$\omega_2 \to (\omega_1^{\omega+2} + 2, \omega_1 + 2)^2$.
-/
theorem _root_.eureka_erdos_1172_part3 :
    GCH → OrdinalRamsey (ω_ 2) (ω_ 1 ^ (ω + 2) + 2) (ω_ 1 + 2) := by
  sorry
