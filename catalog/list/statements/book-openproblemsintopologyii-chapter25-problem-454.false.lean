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

/-! Eureka open problem `book-openproblemsintopologyii-chapter25-problem-454`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter25.lean` at 5f895c05f41b, theorem `problem_454`: the other theorems of the file and the project's own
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

/-- The negation of `eureka_book_openproblemsintopologyii_chapter25_problem_454`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter25_problem_454_false :
    ¬ (∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧ SeparableSpace X ∧ FirstCountableTopology X ∧
        CountablyCompactSpace X ∧ ¬ CompactSpace X) := by
  sorry
