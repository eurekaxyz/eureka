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

/-! Eureka open problem `book-openproblemsintopologyii-chapter26-problem-464`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter26.lean` at 5f895c05f41b, theorem `problem_464`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Linearly Lindelöf problems

*Reference:* Elliott Pearl, *Linearly Lindelöf problems*, in E. Pearl (ed.),
*Open Problems in Topology II*, Elsevier, 2007, Chapter 26, pp. 225–231.

Regular and normal spaces here are $T_1$, and locally compact spaces are Hausdorff.
We take the spaces in Pavlov's Questions 11–13 to be Tychonoff, the factors in
Question 17 to be regular as in Moore's Michael space construction, and the space in
Question 18 to be Hausdorff. Pearl does not specify separation axioms in these questions.
Questions asking for a ZFC result are stated without additional set-theoretic hypotheses.
-/

section

namespace OpenProblemsInTopologyII.Chapter26

open TopologicalSpace Topology Set
open scoped Cardinal Ordinal

/-- Every increasing open cover indexed by a cardinal has a countable subcover. -/
def LinearlyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (κ : Cardinal.{0}) (U : κ.ord.ToType → Set X), Monotone U → (∀ i, IsOpen (U i)) →
    (⋃ i, U i) = univ → ∃ s : Set κ.ord.ToType, s.Countable ∧ (⋃ i ∈ s, U i) = univ

/-- The negation of `eureka_book_openproblemsintopologyii_chapter26_problem_464`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter26_problem_464_false :
    ¬ (∀ (X : Type) (_ : TopologicalSpace X), T4Space X → LinearlyLindelof X → LindelofSpace X) := by
  sorry
