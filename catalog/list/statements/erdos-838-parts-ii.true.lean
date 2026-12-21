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

/-! Eureka open problem `erdos-838-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/838.lean` at 5f895c05f41b, theorem `erdos_838.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 838

*References:*
- [erdosproblems.com/838](https://www.erdosproblems.com/838)
- [Er78c] Erdős, P., *Some more problems on elementary geometry*. Austral. Math. Soc. Gaz. 5
  (1978), 52-54. [PDF](https://www.renyi.hu/~p_erdos/1978-44.pdf)
-/

section

open Filter Asymptotics EuclideanGeometry

namespace Erdos838

/-- The number of convex subsets determined by a finite set $P$ of points of $\mathbb{R}^2$: the
subsets of $P$ that are in convex position (`ConvexIndep`). The empty set, the singletons and the
pairs count as convex. This shifts the count by exactly $1+n+\binom{n}{2}$ for $|P|=n$ compared
with counting only subsets of size at least $3$, and does not affect the asymptotics below. -/
noncomputable def numConvexSubsets (P : Finset ℝ²) : ℕ :=
  Set.ncard {S : Finset ℝ² | S ⊆ P ∧ ConvexIndep (S : Set ℝ²)}

/-- $f(n)$: the least number of convex subsets determined by $n$ points of $\mathbb{R}^2$ with no
three on a line. Such point sets exist for every $n$ (for example $n$ points on a parabola), so
the `sInf` is a true minimum. -/
noncomputable def f (n : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ P : Finset ℝ², P.card = n ∧ NonTrilinear (P : Set ℝ²) ∧
    numConvexSubsets P = m}

/--
Let $f(n)$ be maximal such that any $n$ points in $\mathbb{R}^2$, with no three on a line,
determine at least $f(n)$ different convex subsets. Estimate $f(n)$ - in particular, does there
exist a constant $c$ such that
$$\lim \frac{\log f(n)}{(\log n)^2}=c?$$

A question of Erdős and Hammer [Er78c, p. 53]. This is the second part.
-/
theorem _root_.eureka_erdos_838_parts_ii :
    ∃ c : ℝ, Tendsto (fun n : ℕ ↦ Real.log (f n) / Real.log n ^ 2) atTop (nhds c) := by
  sorry
