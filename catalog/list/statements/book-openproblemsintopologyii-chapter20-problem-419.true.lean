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

/-! Eureka open problem `book-openproblemsintopologyii-chapter20-problem-419`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter20.lean` at 5f895c05f41b, theorem `problem_419`: the other theorems of the file and the project's own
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

/-- Problem 419. Is the existence of a splendid space of cardinality $\kappa$
equivalent to that of a cofinal Kurepa family on a set of size $\kappa$?
Here the family may have finite members, as in Chapter 20. The cardinality
constraint concerns the underlying set. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter20_problem_419 :
    ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ →
      ((∃ (X : Type) (_ : TopologicalSpace X), Splendid X ∧ #X = κ) ↔
        ∃ (Y : Type) (F : Set (Set Y)), #Y = κ ∧ (∀ s ∈ F, s.Countable) ∧
          ∀ a : Set Y, a.Countable →
            (∃ s ∈ F, a ⊆ s) ∧ ((fun s ↦ a ∩ s) '' F).Countable) := by
  sorry
