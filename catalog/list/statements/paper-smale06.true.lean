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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `paper-smale06`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/Smale06.lean` at 5f895c05f41b, theorem `smale_6`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Smale's sixth problem: finiteness of planar relative equilibria

* Stephen Smale, [Mathematical Problems for the Next Century, Problem 6](https://doi.org/10.1007/BF03025291).
* Marshall Hampton and Richard Moeckel, [Finiteness of relative equilibria of the four-body problem](https://doi.org/10.1007/s00222-005-0461-0).

The planar position space is identified with the complex numbers. The center of mass and
the scale are fixed before quotienting by rotations. The general finiteness question is a
proposition below; the two-body case is proved separately.
-/

section

namespace SmaleSix

/-- A collision-free, centered relative equilibrium with moment of inertia
`(1/2) ∑ i, m i * ‖x i‖ ^ 2` normalized to one. -/
def IsRelativeEquilibrium {n : ℕ} (m : Fin n → ℝ) (x : Fin n → ℂ) : Prop :=
  Function.Injective x ∧
  (∑ i, m i • x i) = 0 ∧
  (∑ i, m i * ‖x i‖ ^ 2) = 2 ∧
  ∃ omegaSq : ℝ, 0 < omegaSq ∧ ∀ i,
    (∑ j ∈ Finset.univ.erase i, (m j / ‖x i - x j‖ ^ 3) • (x i - x j)) = omegaSq • x i

/-- Two labeled configurations differ by one common rotation. -/
def SameRotation {n : ℕ} (x y : Fin n → ℂ) : Prop :=
  ∃ u : ℂ, ‖u‖ = 1 ∧ ∀ i, y i = u * x i

/-- Common rotation is an equivalence of labeled configurations. -/
theorem sameRotation_equivalence (n : ℕ) : Equivalence (@SameRotation n) := by
  refine ⟨fun x => ⟨1, by simp, by simp⟩, ?_, ?_⟩
  · intro x y h
    obtain ⟨u, hu, hxy⟩ := h
    have hne : u ≠ 0 := by
      intro hzero
      simp [hzero] at hu
    refine ⟨u⁻¹, by simp [norm_inv, hu], fun i => ?_⟩
    rw [hxy i, ← mul_assoc, inv_mul_cancel₀ hne, one_mul]
  · intro x y z hxy hyz
    obtain ⟨u, hu, hxy⟩ := hxy
    obtain ⟨v, hv, hyz⟩ := hyz
    exact ⟨v * u, by simp [hv, hu], fun i => by rw [hyz i, hxy i, mul_assoc]⟩

/-- The quotient relation on normalized relative equilibria, identifying rotations only. -/
def rotationSetoid {n : ℕ} (m : Fin n → ℝ) :
    Setoid {x : Fin n → ℂ // IsRelativeEquilibrium m x} where
  r x y := SameRotation x.val y.val
  iseqv :=
    ⟨fun _ => (sameRotation_equivalence n).refl _,
      fun h => (sameRotation_equivalence n).symm h,
      fun h₁ h₂ => (sameRotation_equivalence n).trans h₁ h₂⟩

/-- Smale's sixth problem, stated as finiteness of the normalized planar rotation quotient
for each fixed list of positive masses. This proposition is not proved here. -/
def planarRelativeEquilibriaFinite : Prop :=
  ∀ (n : ℕ) (m : Fin n → ℝ), (∀ i, 0 < m i) → Finite (Quotient (rotationSetoid m))

/-- Smale's sixth problem asks whether there are finitely many normalized planar relative
    equilibria up to rotation for each fixed list of positive masses. -/
theorem _root_.eureka_paper_smale06 :
    planarRelativeEquilibriaFinite := by
  sorry
