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

/-! Eureka open problem `wiki-complexityclasses-np-ne-conp`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/ComplexityClasses.lean` at 5f895c05f41b, theorem `NP_ne_coNP`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Relations between complexity classes

This file states open conjectures and textbook facts about the relations between the complexity
classes P, NP, coNP and BPP. The P versus NP problem is in
`FormalConjectures.Millennium.PvsNP`.

*References:*
- [Wikipedia, P (complexity)](https://en.wikipedia.org/wiki/P_(complexity))
- [Wikipedia, co-NP](https://en.wikipedia.org/wiki/Co-NP)
- [Wikipedia, BPP (complexity)](https://en.wikipedia.org/wiki/BPP_(complexity))
-/

section

namespace ComplexityTheory

/-- The negation of `eureka_wiki_complexityclasses_np_ne_conp`: settling the problem the other way. -/
theorem _root_.eureka_wiki_complexityclasses_np_ne_conp_false :
    ¬ (NP ≠ coNP) := by
  sorry
