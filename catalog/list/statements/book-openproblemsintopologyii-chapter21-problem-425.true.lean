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

/-! Eureka open problem `book-openproblemsintopologyii-chapter21-problem-425`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter21.lean` at 5f895c05f41b, theorem `problem_425`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Homogeneous compacta

*Reference:* Jan van Mill, *Homogeneous compacta*, in E. Pearl (ed.),
*Open Problems in Topology II*, Elsevier, 2007, Chapter 21, pp. 189–195.

Problems 424 and 427 are already stated as
`Homogeneous.homogeneousSpace_exists_inj_tendsto` and
`Homogeneous.homogeneousSpace_exists_surjective`, respectively.
-/

section

namespace OpenProblemsInTopologyII.Chapter21

open TopologicalSpace
open scoped Cardinal

/--
Problem 425 (Problem 2, van Douwen). Is there a homogeneous compact Hausdorff space
with cellularity greater than $\mathfrak c$?

The cellularity exceeds $\mathfrak c$ precisely when some family of pairwise disjoint
nonempty open sets has cardinality greater than $\mathfrak c$.
-/
theorem _root_.eureka_book_openproblemsintopologyii_chapter21_problem_425 :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ CompactSpace X ∧ HomogeneousSpace X ∧
      ∃ U : Set (Set X), 𝔠 < #U ∧ U.PairwiseDisjoint id ∧ ∀ u ∈ U, IsOpen u ∧ u.Nonempty := by
  sorry
