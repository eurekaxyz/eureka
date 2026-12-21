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

/-! Eureka open problem `erdos-15-weighted-prime-gaps`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/15.lean` at 5f895c05f41b, theorem `erdos_15.variants.weighted_prime_gaps`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 15: Convergence of Series with Primes

*References:*
- [erdosproblems.com/15](https://www.erdosproblems.com/15)
- [Er98] Erdős, Paul, *Some of my new and almost new problems and results in combinatorial
  number theory*. Number theory (Eger, 1996) (1998), 169–180.
-/

section

namespace Erdos15

open Filter Topology

/--
Erdős [Er98] also conjectured that for every $c>0$ the series
$$\sum_{n=3}^\infty \frac{(-1)^n}{n(p_{n+1}-p_n)(\log\log n)^c}$$
converges. We start at $n=3$ so that $\log\log n$ is positive.
-/
theorem _root_.eureka_erdos_15_weighted_prime_gaps :
    ∀ c > (0 : ℝ), ∃ l : ℝ, Tendsto (fun N ↦ ∑ k ∈ Finset.range N,
      (-1 : ℝ) ^ (k + 3) / ((k + 3 : ℝ) * primeGap (k + 2) *
        Real.log (Real.log (k + 3)) ^ c)) atTop (𝓝 l) := by
  sorry
