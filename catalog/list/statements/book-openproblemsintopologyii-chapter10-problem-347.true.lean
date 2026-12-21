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

/-! Eureka open problem `book-openproblemsintopologyii-chapter10-problem-347`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter10.lean` at 5f895c05f41b, theorem `problem_347`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Twenty problems in set-theoretic topology

*References:*
- M. Hrušák and J. T. Moore, *Introduction: Twenty problems in set-theoretic topology*,
  in E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 10, pp. 111–113.
- A. Dow, *Sequential order*, ibid., Chapter 12, pp. 125–127.
- I. Farah, *The fourth head of $\beta\mathbb N$*, ibid., Chapter 14, pp. 135–142.
- J. T. Moore, [Some of the combinatorics related to Michael's problem](
  https://pi.math.cornell.edu/~justin/Ftp/MichaelProblem.pdf), §1.

This introductory list has its own numbering. For questions repeated later, we use
the later chapter's marginal numbers where available. The statements concern the
spaces themselves, without additional set-theoretic assumptions.
-/

section

namespace OpenProblemsInTopologyII.Chapter10

open TopologicalSpace Set

/-- Problem 11 (Dow), also Chapter 14, Question 2 (347) in counterexample form.
Is every extremally disconnected Hausdorff continuous image of the Stone–Čech
remainder of the discrete natural numbers separable? -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter10_problem_347 :
    ∀ (X : Type) (_ : TopologicalSpace X), T2Space X → ExtremallyDisconnected X →
      (∃ f : {x : StoneCech ℕ // x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ)} → X,
        Continuous f ∧ Function.Surjective f) → SeparableSpace X := by
  sorry
