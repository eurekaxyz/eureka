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

/-! Eureka open problem `erdos-132-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/132.lean` at 5f895c05f41b, theorem `erdos_132.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 132

*References:*
- [erdosproblems.com/132](https://www.erdosproblems.com/132)
- [CDL25] F. Clemen, A. Dumitrescu, and D. Liu, On multiplicities of interpoint distances. arXiv:2505.04283 (2025).
- [Er84c] Erdős, Paul, Some old and new problems in combinatorial geometry. Convexity and graph theory (Jerusalem, 1981) (1984), 129-136.
- [Er97e] Erdős, Paul, Some of my favourite unsolved problems. Math. Japon. (1997), 527-537.
- [ErFi95] Erdős, Paul and Fishburn, Peter C., Multiplicities of interpoint distances in finite planar sets. Discrete Appl. Math. (1995), 141--147.
- [HoPa34] Hopf, H. and Pannwitz, E., Aufgabe 167. Jber. Deutsch. Math. Verein. (1934), 114.
-/

section

open Filter EuclideanGeometry
open scoped EuclideanGeometry

namespace Erdos132

/--
The number of **unordered pairs** of distinct points of `P` at distance exactly $d$.
-/
noncomputable def distanceMultiplicity (P : Finset ℝ²) (d : ℝ) : ℕ :=
  (P.offDiag.filter fun p => dist p.1 p.2 = d).card / 2

/--
The set of distances that occur in `P` at least once but between at most $|P|$ pairs of points.
-/
noncomputable def lowMultiplicityDistances (P : Finset ℝ²) : Set ℝ :=
  {d | 0 < distanceMultiplicity P d ∧ distanceMultiplicity P d ≤ P.card}

/--
The minimum, over all configurations of $n$ points in the plane, of the number of distances that
occur at least once but between at most $n$ pairs of points.
-/
noncomputable def minLowMultiplicityDistances (n : ℕ) : ℕ :=
  sInf {(lowMultiplicityDistances P).ncard | (P : Finset ℝ²) (_ : P.card = n)}

/--
Let $A\subset \mathbb{R}^2$ be a set of $n$ points. Must there be two distances which occur at
least once but between at most $n$ pairs of points?

Note: we restrict to $n \geq 5$ following [Er84c]; the statement is false for $n = 4$, as
witnessed by two equilateral triangles of the same side-length glued together (see
`erdos_132.variants.four_points`).
-/
theorem _root_.eureka_erdos_132_parts_i :
    ∀ P : Finset ℝ², 5 ≤ P.card →
    2 ≤ (lowMultiplicityDistances P).ncard := by
  sorry
