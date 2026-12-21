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

/-! Eureka open problem `paper-cardinalitylindelof`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/CardinalityLindelof.lean` at 5f895c05f41b, theorem `HasGδSingletons.lindelof_card`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Conjecture about cardinality of Lindelöf spaces

The conjecture asks for a Lindelöf Tychonoff space where all singletons are G_δ sets
and which has cardinality > 𝔠.

This is Problem 1 in https://www.math.md/files/basm/y2013-n2-3/y2013-n2-3-(pp37-46).pdf.pdf

*Reference:*
* [Selected Old Open Problems in General Topology](https://www.math.md/files/basm/y2013-n2-3/y2013-n2-3-(pp37-46).pdf.pdf)
  by A. V. Arhangel’skii

-/

section

open Cardinal

namespace CardinalityLindelof

/--
Is there a Lindelöf Tychonoff space with singletons as Gδ sets with cardinality greater than
the continuum?

Note: the cited paper uses a blanket convention that all spaces are Tychonoff.
-/
theorem _root_.eureka_paper_cardinalitylindelof :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T35Space X ∧ HasGδSingletons X ∧ LindelofSpace X ∧ 𝔠 < #X := by
  sorry
