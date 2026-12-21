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

/-! Eureka open problem `arxiv-2611-22656-realgolombrulers`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2611.22656/RealGolombRulers.lean` at 5f895c05f41b, theorem `real_and_integer_optima_agree`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Golomb rulers with real marks

An integer Golomb ruler measures a different distance with each pair of marks.
Notik allows real marks, requiring all distances to be at least one and any two of them
to differ by at least one. Can this relaxation ever shorten the best ruler?

*References:*
* E. Notik, [Golomb rulers with real marks](https://arxiv.org/abs/2611.22656v3),
  Definition 1 and Section 10, first question.
* [OEIS A003022](https://oeis.org/A003022), optimal integer lengths.
-/

section

namespace Arxiv.«2611.22656»

/-- A normalized ruler with $k+1$ marks and unit separation as in Definition 1.
For integer marks, unit separation of the distances is equivalent to their distinctness. -/
def IsRuler {R : Type*} [Ring R] [LinearOrder R] {k : ℕ} (x : Fin (k + 1) → R) : Prop :=
  x 0 = 0 ∧
  (∀ i j, i < j → 1 ≤ x j - x i) ∧
  ∀ i j u v, i < j → u < v → (i, j) ≠ (u, v) →
    1 ≤ |(x j - x i) - (x v - x u)|

/-- Is $G_{\mathbb R}(n)=G_{\mathbb Z}(n)$ for every $n$? Equivalently, for every real
ruler, is there an integer ruler with the same number of marks and no greater length?
Here $n=k+1$, so the last mark has index $k$. -/
theorem _root_.eureka_arxiv_2611_22656_realgolombrulers :
    ∀ (k : ℕ) (x : Fin (k + 1) → ℝ), IsRuler x →
      ∃ y : Fin (k + 1) → ℤ, IsRuler y ∧ (y (Fin.last k) : ℝ) ≤ x (Fin.last k) := by
  sorry
