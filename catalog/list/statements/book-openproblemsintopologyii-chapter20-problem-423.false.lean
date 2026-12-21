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

/-! Eureka open problem `book-openproblemsintopologyii-chapter20-problem-423`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter20.lean` at 5f895c05f41b, theorem `problem_423`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Good, splendid and Jakovlev spaces

*References:*
- I. Juhász and W. A. R. Weiss, *Good, splendid and Jakovlev*, in E. Pearl (ed.),
  *Open Problems in Topology II*, Elsevier, 2007, Chapter 20, pp. 185–188.
- S. Clontz and A. Dow, [Almost compatible functions and infinite length games](
  https://webpages.charlotte.edu/adow/InfiniteGames.pdf), Lemma 13 and Question 15.

The question numbers refer to the margins. We use the chapter's definition of a
Jakovlev space. Questions about examples in ZFC are stated without extra hypotheses.
-/

section

namespace OpenProblemsInTopologyII.Chapter20

open Set
open scoped Cardinal Ordinal

/-- A good space is regular Hausdorff, countably compact and locally countable. -/
def Good (X : Type) [TopologicalSpace X] : Prop :=
  T3Space X ∧ CountablyCompactSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- A good space is splendid if closures of countable sets are countable. -/
def Splendid (X : Type) [TopologicalSpace X] : Prop :=
  Good X ∧ ∀ s : Set X, s.Countable → (closure s).Countable

/-- Each point has a unique level. Its countable open neighborhood can meet only
lower levels away from the point. Every infinite subset of a level has an
accumulation point in the whole space. -/
def Jakovlev (X : Type) [TopologicalSpace X] : Prop :=
  ℵ₀ < #X ∧ T3Space X ∧ ∃ level : X → ℕ,
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable ∧
      ∀ y ∈ U, y ≠ x → level y < level x) ∧
    ∀ n : ℕ, ∀ A : Set X, A ⊆ level ⁻¹' {n} → A.Infinite → (derivedSet A).Nonempty

/-- The cardinality predicate $J(\kappa)$ of the chapter. -/
def J (κ : Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Jakovlev X ∧ #X = κ

/-- The negation of `eureka_book_openproblemsintopologyii_chapter20_problem_423`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter20_problem_423_false :
    ¬ (∀ κ : Cardinal.{0}, ∃ μ : Cardinal.{0}, κ ≤ μ ∧ J μ) := by
  sorry
