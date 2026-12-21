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

/-! Eureka open problem `arxiv-2212-10953-quaternarylegendrepairs`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2212.10953/QuaternaryLegendrePairs.lean` at 5f895c05f41b, theorem `quaternary_legendre_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Quaternary Legendre pairs

Two words over $\{1,-1,i,-i\}$ form a quaternary Legendre pair if their periodic
autocorrelations sum to $-2$ at each nonzero cyclic shift. Kotsireas and Winterhof
conjecture that such a pair exists at every positive even length.

*References:*
- I. S. Kotsireas and A. Winterhof,
  [Quaternary Legendre Pairs](https://arxiv.org/abs/2212.10953), pp. 1–3.
- J. Jedwab and T. Pender,
  [Two Constructions of Quaternary Legendre Pairs of Even Length](https://arxiv.org/abs/2408.08472),
  Conjecture 1.
-/

section

namespace Arxiv.«2212.10953»

open scoped ComplexConjugate

/-- Each entry is one of the four fourth roots of unity. -/
def IsQuaternary {ℓ : ℕ} (a : Fin ℓ → ℂ) : Prop :=
  ∀ j, a j = 1 ∨ a j = -1 ∨ a j = Complex.I ∨ a j = -Complex.I

/-- Periodic autocorrelation with the shifted entry conjugated. -/
noncomputable def periodicAutocorrelation {ℓ : ℕ} (a : Fin ℓ → ℂ) (s : Fin ℓ) : ℂ :=
  ∑ j : Fin ℓ, a j * conj (a (j + s))

/-- Equation (1) extended to all nonzero shifts as on page 2 of Kotsireas and Winterhof. -/
def IsQuaternaryLegendrePair {ℓ : ℕ} (a b : Fin ℓ → ℂ) : Prop :=
  0 < ℓ ∧ IsQuaternary a ∧ IsQuaternary b ∧
    ∀ s : Fin ℓ, s.val ≠ 0 →
      periodicAutocorrelation a s + periodicAutocorrelation b s = -2

/-- Kotsireas and Winterhof conjecture that every positive even length admits a
quaternary Legendre pair. See also Conjecture 1 of Jedwab and Pender. -/
theorem _root_.eureka_arxiv_2212_10953_quaternarylegendrepairs (N : ℕ) (hN : 1 ≤ N) :
    ∃ a b : Fin (2 * N) → ℂ, IsQuaternaryLegendrePair a b := by
  sorry
