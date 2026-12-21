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

/-! Eureka open problem `book-openproblemsintopologyii-chapter27-problem-502`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter27.lean` at 5f895c05f41b, theorem `problem_502`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Small Dowker spaces

*Reference:* Paul J. Szeptycki, *Small Dowker spaces*, in E. Pearl (ed.),
*Open Problems in Topology II*, Elsevier, 2007, Chapter 27, pp. 233–240.

These are the questions in the book without extra set-theoretic assumptions,
except for Problem 499, which explicitly assumes the continuum hypothesis.
In particular, an example under CH alone would not settle Problem 490 in ZFC.
-/

section

namespace OpenProblemsInTopologyII.Chapter27

open TopologicalSpace Set
open scoped Cardinal

/-- A normal Hausdorff space whose product with the closed unit interval is not normal. -/
def Dowker (X : Type) [TopologicalSpace X] : Prop :=
  T4Space X ∧ ¬ NormalSpace (X × unitInterval)

/-- Every point has a countable open neighborhood. -/
def LocallyCountable (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- The negation of `eureka_book_openproblemsintopologyii_chapter27_problem_502`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter27_problem_502_false :
    ¬ (∃ (X : Type) (_ : TopologicalSpace X), Dowker X ∧
      ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
        ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v ∧ ∃ u ∈ U, v ⊆ u) ∧ ⋃₀ V = univ ∧
          ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {v ∈ V | (v ∩ W).Nonempty}.Countable) := by
  sorry
