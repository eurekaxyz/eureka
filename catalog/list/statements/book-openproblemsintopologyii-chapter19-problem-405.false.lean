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

/-! Eureka open problem `book-openproblemsintopologyii-chapter19-problem-405`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter19.lean` at 5f895c05f41b, theorem `problem_405`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Completely separable MAD families

Michael Hrušák and Petr Simon, [Completely separable MAD families](
https://www.matmor.unam.mx/~michael/reprints_files/completely_separable.pdf),
in E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 19, pp. 179–184.

Questions asking for a construction in ZFC are stated as existence questions without
additional set-theoretic hypotheses. Problems 5 and 7 are topological versions of Problem 3.

* S. Shelah, *MAD saturated families and SANE player*, Canad. J. Math. 63 (2011), 1416–1435.
* D. Chodounský and O. Guzmán, *Indestructibility of ideals and MAD families*,
  Ann. Pure Appl. Logic 172 (2021), 102905, Definition 5 and Proposition 20.
-/

section

open Set Filter
open scoped Cardinal

namespace OpenProblemsInTopologyII.Chapter19

/-- The chapter requires both the family and each member to be infinite. -/
def IsAD (𝒜 : Set (Set ℕ)) : Prop :=
  𝒜.Infinite ∧ (∀ A ∈ 𝒜, A.Infinite) ∧ 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

/-- A maximal almost disjoint family on the natural numbers. -/
def IsMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsAD 𝒜 ∧ ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (A ∩ X).Infinite

/-- The containment in the second alternative on p. 179 is literal. -/
def IsCompletelySeparableMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsMAD 𝒜 ∧ ∀ M : Set ℕ, (∃ A ∈ 𝒜, A ⊆ M) ∨ ∃ ℬ ⊆ 𝒜, ℬ.Finite ∧ M ⊆ ⋃₀ ℬ

/-- The negation of `eureka_book_openproblemsintopologyii_chapter19_problem_405`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter19_problem_405_false :
    ¬ (∃ 𝒜, IsCompletelySeparableMAD 𝒜) := by
  sorry
