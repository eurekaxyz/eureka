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

/-! Eureka open problem `book-openproblemsintopologyii-chapter25-problem-461`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter25.lean` at 5f895c05f41b, theorem `problem_461`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# First countable, countably compact, noncompact spaces

*References:*
* P. J. Nyikos, *First countable, countably compact, noncompact spaces*, in E. Pearl (ed.),
  *Open Problems in Topology II*, Elsevier, 2007, Chapter 25, pp. 217–224.
* L. F. Aurichi, *Examples from trees, related to discrete subsets, pseudo-radiality and
  ω-boundedness*, Topology and its Applications 156 (2009), 775–782. This answers Problem 2.

Nyikos assumes all spaces are Hausdorff. Problem 1 asks for an example in ZFC,
so the existence statement has no additional set-theoretic hypotheses.
-/

section

open TopologicalSpace Cardinal

namespace OpenProblemsInTopologyII.Chapter25

/-- A space is $\omega$-bounded if every countable subset has compact closure. -/
def IsOmegaBounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Countable → IsCompact (closure s)

/--
A cofinal Kurepa family on $Y$ consists of countably infinite subsets of $Y$.
Each countable subset of $Y$ lies in a member of the family and has only countably
many distinct traces of members on it. The covering condition forces $Y$ to be the
union of the family.
-/
def IsCofinalKurepaFamily {Y : Type*} (F : Set (Set Y)) : Prop :=
  (∀ s ∈ F, s.Countable ∧ s.Infinite) ∧
    ∀ a : Set Y, a.Countable → (∃ s ∈ F, a ⊆ s) ∧ ((fun s ↦ a ∩ s) '' F).Countable

/--
Problem 7 (461). Can zero-dimensionality be dropped from Theorem 3.2? For every
infinite cardinal $\kappa$, is the existence of a cofinal Kurepa family of size $\kappa$
equivalent to that of a locally metrizable $\omega$-bounded Hausdorff space of weight
$\kappa$?
-/
theorem _root_.eureka_book_openproblemsintopologyii_chapter25_problem_461 :
    ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ →
      ((∃ (Y : Type) (F : Set (Set Y)), IsCofinalKurepaFamily F ∧ #F = κ) ↔
        ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ IsOmegaBounded X ∧
          (∀ x : X, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ MetrizableSpace U) ∧
          IsLeast {c | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = c} κ) := by
  sorry
