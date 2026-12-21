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

/-! Eureka open problem `wiki-normalityofpi`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/NormalityOfPi.lean` at 5f895c05f41b, theorem `pi_normal_base_ten`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Normality of mathematical constants

Despite extensive empirical evidence—billions of digits have been computed for $\pi$,
$e$, and $\sqrt{2}$, all showing near-uniform digit distribution—it is an open problem
whether any of the classical constants $\pi$, $e$, $\sqrt{2}$, $\ln 2$, or $\varphi$ is
normal in any base.

*References:*
* [Wikipedia (Normal number)](https://en.wikipedia.org/wiki/Normal_number)
* [Wikipedia (Pi)](https://en.wikipedia.org/wiki/Pi)
-/

section

open Real

namespace NormalNumber

/-- The negation of `eureka_wiki_normalityofpi`: settling the problem the other way. -/
theorem _root_.eureka_wiki_normalityofpi_false :
    ¬ (IsNormalInBase 10 π) := by
  sorry
