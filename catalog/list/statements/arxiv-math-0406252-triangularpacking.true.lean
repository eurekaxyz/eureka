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

/-! Eureka open problem `arxiv-math-0406252-triangularpacking`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/math.0406252/TriangularPacking.lean` at 5f895c05f41b, theorem `triangular_packing`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Removing one ball from a triangular rack

Arrange balls of unit diameter in $k$ rows of lengths $1,\ldots,k$. Their centers span
an equilateral triangle of side $k-1$. The conjecture says that after removing one ball,
no rearrangement puts all remaining centers in a smaller equilateral triangle.

Oler proved optimality for the full array and asked about removing one point.
Graham and Lubachevsky attribute the conjecture to Newman among others.

*References:*
- R. L. Graham and B. D. Lubachevsky,
  [Dense Packings of Equal Disks in an Equilateral Triangle](https://arxiv.org/abs/math/0406252),
  abstract and Sections 1 and 6.
- N. Oler, [A finite packing problem](https://doi.org/10.4153/CMB-1961-018-7), p. 155.
- P. Amore, [Circle packing in regular polygons](https://arxiv.org/abs/2212.12287), footnote 2.
-/

section

open scoped EuclideanGeometry

namespace Arxiv.«math.0406252»

/-- The centers in $P$ are at least one unit apart and lie in a closed equilateral
triangle of side $s$. The three vertices need not be centers. -/
def IsTriangularPacking (P : Finset ℝ²) (s : ℝ) : Prop :=
  (P : Set ℝ²).Pairwise (fun x y => 1 ≤ dist x y) ∧
    ∃ V : Finset ℝ², V.card = 3 ∧ (V : Set ℝ²).Pairwise (fun x y => dist x y = s) ∧
      (P : Set ℝ²) ⊆ convexHull ℝ (V : Set ℝ²)

/-- For $k\ge 2$, any equilateral triangle containing $k(k+1)/2-1$ points at pairwise
distances at least one has side length at least $k-1$. -/
theorem _root_.eureka_arxiv_math_0406252_triangularpacking (k : ℕ) (hk : 2 ≤ k) (P : Finset ℝ²) (s : ℝ) (hP : P.card = Nat.triangular k - 1) (h : IsTriangularPacking P s) :
    (k : ℝ) - 1 ≤ s := by
  sorry
