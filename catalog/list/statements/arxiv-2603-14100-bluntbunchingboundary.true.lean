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

/-! Eureka open problem `arxiv-2603-14100-bluntbunchingboundary`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2603.14100/BluntBunchingBoundary.lean` at 5f895c05f41b, theorem `blunt_bunching_boundary_dimH_le_one`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The boundary between blunt bunching and customization

Completing the square in the profit functional (1.1) gives the minimization objective in
the planar Rochet–Choné model.

## References

* R. J. McCann, L. D. O'Brien, and C. Rankin, [On the Hausdorff dimension and singularities of the
  monopolist's free boundary curve](https://arxiv.org/abs/2603.14100v2), §1.1, condition (e).
-/

section

open Set Economics.PlanarScreening

namespace Arxiv.«2603.14100»

local notation "Plane" => EuclideanSpace ℝ (Fin 2)

/-- The blunt-bunching region $X_1^0$ consists of interior types whose one-dimensional
allocation fibers meet the fixed boundary at least twice. -/
def bluntBunchingRegion (X : Set Plane) (u : Plane → ℝ) : Set Plane :=
  {x ∈ X ∩ bunchingRegion X u | 2 ≤ (leaf X u x ∩ frontier X).encard}

/-- Under assumptions (a)–(c) of §1.1, the part of the customization boundary in the
blunt-bunching region has Hausdorff dimension at most one, as conjectured in condition (e). -/
theorem _root_.eureka_arxiv_2603_14100_bluntbunchingboundary (X : Set Plane) (hX : IsTypeDomain X) (hs : (frontier X \ smoothBoundary X).Finite) (u : Plane → ℝ) (hu : IsMinimizer X u) (hc : ContDiffOn ℝ 1 u (closure X)) (hl : LocallyLipschitzOn (tameBunchingRegion X u) (gradientWithin u (closure X))) :
    dimH (bluntBunchingRegion X u ∩ frontier (customizationRegion X u)) ≤ 1 := by
  sorry
