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

/-! Eureka open problem `arxiv-2106-03214-stabilizerrank`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2106.03214/StabilizerRank.lean` at 5f895c05f41b, theorem `superpolynomial_stabilizer_rank`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Stabilizer rank of magic-state tensor powers

The stabilizer rank of a quantum state is the least number of stabilizer states whose complex
linear span contains it. On the Boolean cube, stabilizer states are quadratic phases supported
on affine subspaces. Tensor powers of the qubit $T$ magic state have amplitudes proportional
to $\exp(\pi i/4)^{|x|}$, where $|x|$ is Hamming weight. Their rank controls classical simulation
methods for circuits with non-Clifford gates.

*References:*
- S. Peleg, A. Shpilka and B. L. Volk,
  [Lower Bounds on Stabilizer Rank](https://arxiv.org/abs/2106.03214), Sections 1.4, 1.5 and 2.1.
- P. Sinha and B. Lovitz,
  [Improved bounds on stabilizer extent and Clifford rank](https://arxiv.org/abs/2610.06819).
-/

section

namespace Arxiv.«2106.03214».StabilizerRank

/-- The computational-basis indices of $n$ qubits. -/
abbrev BitVector (n : ℕ) := Fin n → ZMod 2

/-- A linear Boolean function with coefficient vector $l$. -/
def linearValue {n : ℕ} (l x : BitVector n) : ZMod 2 := ∑ i, l i * x i

/-- A Boolean quadratic function. Diagonal coefficients also supply linear terms. -/
def quadraticValue {n : ℕ} (q : Matrix (Fin n) (Fin n) (ZMod 2))
    (x : BitVector n) : ZMod 2 := ∑ i, ∑ j, q i j * x i * x j

open scoped Classical in
/-- An unnormalized stabilizer function on the affine subspace $t+U$. -/
noncomputable def stabilizerFunction {n : ℕ} (U : Submodule (ZMod 2) (BitVector n))
    (t l : BitVector n) (q : Matrix (Fin n) (Fin n) (ZMod 2)) (x : BitVector n) : ℂ :=
  if x - t ∈ U then
    Complex.I ^ (linearValue l x).val * (-1) ^ (quadraticValue q x).val
  else 0

/-- An unnormalized quadratic-phase representative on a nonempty affine support.
Constant phases are absorbed by the coefficients in a decomposition. -/
def IsStabilizerFunction {n : ℕ} (f : BitVector n → ℂ) : Prop :=
  ∃ U t l q, f = stabilizerFunction U t l q

/-- An exact decomposition into $r$ stabilizer functions with arbitrary complex coefficients. -/
def HasStabilizerDecomposition {n : ℕ} (r : ℕ) (f : BitVector n → ℂ) : Prop :=
  ∃ (c : Fin r → ℂ) (s : Fin r → BitVector n → ℂ),
    (∀ j, IsStabilizerFunction (s j)) ∧ ∀ x, f x = ∑ j, c j * s j x

/-- The relative phase between the two amplitudes of the qubit $T$ state. -/
noncomputable def magicPhase : ℂ := Complex.exp (Real.pi * Complex.I / 4)

/-- Hamming weight of a Boolean vector. -/
def weight {n : ℕ} (x : BitVector n) : ℕ := ∑ i, (x i).val

/-- The amplitudes of $T^{\otimes n}$ with their common normalization removed. -/
noncomputable def magicState (n : ℕ) (x : BitVector n) : ℂ := magicPhase ^ weight x

/--
Does the stabilizer rank of $T^{\otimes n}$ grow faster than every polynomial? This is the
super-polynomial lower-bound problem in [Peleg–Shpilka–Volk, Sections 1.1 and 1.5]. Its
normalization and its Clifford-equivalent $H$-state formulation have the same rank.
-/
theorem _root_.eureka_arxiv_2106_03214_stabilizerrank :
    ∀ d C : ℕ, ∃ N : ℕ, ∀ n ≥ N, ∀ r : ℕ,
      HasStabilizerDecomposition r (magicState n) → C * n ^ d < r := by
  sorry
