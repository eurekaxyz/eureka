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

/-! Eureka open problem `book-openproblemsintopologyii-chapter22-problem-429`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter22.lean` at 5f895c05f41b, theorem `problem_429`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Compact spaces with hereditarily normal squares

*Reference:* Justin Tatch Moore, *Compact spaces with hereditarily normal squares*,
in E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 22, pp. 197–200.
The three questions appear on p. 198.

We use `CompletelyNormalSpace` for hereditary normality, by
`completelyNormalSpace_iff_forall_normalSpace`.
-/

section

namespace OpenProblemsInTopologyII.Chapter22

open TopologicalSpace

/-- A space is premetric of degree at most two if it admits a continuous map to a
metric space with at most two points in each fiber. -/
def PremetricOfDegreeAtMostTwo (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : MetricSpace Y) (f : X → Y), Continuous f ∧
    ∀ y : Y, (f ⁻¹' {y}).encard ≤ 2

/-- Problem 429 (Question 2). Must a compact Hausdorff space whose square is
hereditarily normal be premetric of degree at most two? -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter22_problem_429 :
    ∀ (X : Type) (_ : TopologicalSpace X), T2Space X → CompactSpace X →
      CompletelyNormalSpace (X × X) → PremetricOfDegreeAtMostTwo X := by
  sorry
