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

/-! Eureka open problem `book-openproblemsintopologyii-chapter23-problem-433`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter23.lean` at 5f895c05f41b, theorem `problem_433`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The metrization problem for Fréchet groups

*References:*
* J. T. Moore and S. Todorčević, *The metrization problem for Fréchet groups*, in
  E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 23, pp. 201–206.
* J. Brendle and M. Hrušák, *Countable Fréchet Boolean groups: an independence result*,
  Journal of Symbolic Logic 74 (2009), 1061–1068, §1.
* M. Hrušák and U. A. Ramos-García, *Malykhin's problem*, Advances in Mathematics 262
  (2014), 193–212.

All groups in the chapter are Hausdorff. The independence results below are recorded
in prose. The Lean statements concern topological spaces and groups in the ambient universe.
-/

section

namespace OpenProblemsInTopologyII.Chapter23

open TopologicalSpace
open scoped Cardinal symmDiff

/--
Question 1 (432) asks whether the Boolean group of finite subsets of $\mathbb N$
admits a nonmetrizable Hausdorff Fréchet–Urysohn group topology. Inversion is the
identity, so it suffices to require joint continuity of symmetric difference.

Under $\mathfrak p > \aleph_1$ such a topology exists (Brendle and Hrušák, §1).
In the model of Hrušák and Ramos-García none exists, since this group is countable.
-/
def HasBooleanExample : Prop :=
  ∃ _ : TopologicalSpace (Finset ℕ),
    T2Space (Finset ℕ) ∧ FrechetUrysohnSpace (Finset ℕ) ∧ ¬ MetrizableSpace (Finset ℕ) ∧
      Continuous (fun p : Finset ℕ × Finset ℕ ↦ p.1 ∆ p.2)

/--
Question 2 (433). If a nonmetrizable separable Fréchet–Urysohn group exists, can one
take the group to be $([\mathbb N]^{<\omega},\triangle)$?
-/
theorem _root_.eureka_book_openproblemsintopologyii_chapter23_problem_433 :
    (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      SeparableSpace G ∧ FrechetUrysohnSpace G ∧ ¬ MetrizableSpace G) → HasBooleanExample := by
  sorry
