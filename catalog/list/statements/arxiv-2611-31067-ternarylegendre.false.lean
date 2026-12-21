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

/-! Eureka open problem `arxiv-2611-31067-ternarylegendre`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2611.31067/TernaryLegendre.lean` at 5f895c05f41b, theorem `ternary_legendre_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ternary Legendre pairs

A ternary Legendre pair consists of two words over the complex cube roots of unity whose
periodic autocorrelations sum to $-2$ at each nonzero shift. Kotsireas, Liu and Winterhof
conjecture that such pairs exist at every length $\ell\equiv -1\pmod 3$.

*Reference:* I. S. Kotsireas, H. Liu and A. Winterhof,
[$k$-ary Legendre pairs](https://arxiv.org/abs/2611.31067), equation (1) and Conjecture 10.
-/

section

namespace Arxiv.«2611.31067»

open scoped ComplexConjugate

/-- Periodic autocorrelation at shift $s$, with the shifted entry conjugated. -/
noncomputable def periodicAutocorrelation {ℓ : ℕ} (a : Fin ℓ → ℂ) (s : Fin ℓ) : ℂ :=
  ∑ j : Fin ℓ, a j * conj (a (j + s))

/-- A pair of words over the cube roots of unity satisfying the Legendre correlation condition.
As noted after equation (1), the condition extends to all nonzero shifts. -/
def IsTernaryLegendrePair {ℓ : ℕ} (a b : Fin ℓ → ℂ) : Prop :=
  2 ≤ ℓ ∧ (∀ j, a j ^ 3 = 1) ∧ (∀ j, b j ^ 3 = 1) ∧
    ∀ s : Fin ℓ, s.val ≠ 0 →
      periodicAutocorrelation a s + periodicAutocorrelation b s = -2

/-- The negation of `eureka_arxiv_2611_31067_ternarylegendre`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2611_31067_ternarylegendre_false :
    ¬ (∀ (ℓ : ℕ) (hℓ : ℓ % 3 = 2), ∃ a b : Fin ℓ → ℂ, IsTernaryLegendrePair a b) := by
  sorry
