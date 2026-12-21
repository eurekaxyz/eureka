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

/-! Eureka open problem `book-openproblemsintopologyii-chapter29-problem-519`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter29.lean` at 5f895c05f41b, theorem `problem_519`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The Scarborough–Stone problem

*Reference:* J. E. Vaughan, *The Scarborough–Stone problem*, in E. Pearl (ed.),
*Open Problems in Topology II*, Elsevier, 2007, Chapter 29, pp. 249–256.

Vaughan assumes that all spaces are Hausdorff. The products below have the product topology
and the index sets are arbitrary. Problem 1.2 asks for a construction in ZFC, so the
existence statement has no additional set-theoretic hypotheses.
-/

section

namespace OpenProblemsInTopologyII.Chapter29

/-- The negation of `eureka_book_openproblemsintopologyii_chapter29_problem_519`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter29_problem_519_false :
    ¬ (∀ (ι : Type) (G : ι → Type) (_ : ∀ i, Group (G i)) (_ : ∀ i, TopologicalSpace (G i)),
      (∀ i, IsTopologicalGroup (G i)) → (∀ i, T2Space (G i)) →
        (∀ i, SeqCompactSpace (G i)) → CountablyCompactSpace (∀ i, G i)) := by
  sorry
