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

/-! Eureka open problem `erdos-657-higher-dim`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/657.lean` at 5f895c05f41b, theorem `erdos_657.variants.higher_dim`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 657

*References:*
- [erdosproblems.com/657](https://www.erdosproblems.com/657)
- [Er73] Erdős, P., *Problems and results on combinatorial number theory*. A survey of
  combinatorial theory (Proc. Internat. Sympos., Colorado State Univ., Fort Collins, Colo., 1971)
  (1973), 117-138.
- [Er75f] Erdős, Paul, *On some problems of elementary and combinatorial geometry*. Ann. Mat.
  Pura Appl. (4) (1975), 99-108.
- [ErPa90] Erdős, P. and Pach, J., *Variations on the theme of repeated distances*.
  Combinatorica (1990), 261-269.
- [Er97e] Erdős, Paul, *Some of my favourite unsolved problems*. Math. Japon. (1997), 527-537.
- [Du08] Dumitrescu, Adrian, *On distinct distances and λ-free point sets*. Discrete Math.
  (2008), 6533-6538.
-/

section

open Filter
open scoped EuclideanGeometry

namespace Erdos657

/--
In [Er73] Erdős attributes the problem, more generally in $\mathbb{R}^k$, to himself and Davies:
for every fixed $k \geq 1$, is there a function $f$ with $f(n)\to \infty$ such that every set of
$n$ points in $\mathbb{R}^k$ with no isosceles triangles determines at least $f(n)n$ distinct
distances?

Here the dimension $k$ is fixed and $f$ may depend on $k$.
-/
theorem _root_.eureka_erdos_657_higher_dim :
    ∀ k : ℕ, 1 ≤ k → ∃ f : ℕ → ℝ, Tendsto f atTop atTop ∧
      ∀ n : ℕ, ∀ A : Finset (ℝ^k), A.card = n → (A : Set (ℝ^k)).IsIsoscelesFree →
        f n * (n : ℝ) ≤ (distinctDistances A : ℝ) := by
  sorry
