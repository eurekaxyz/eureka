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

/-! Eureka open problem `erdos-87-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/87.lean` at 5f895c05f41b, theorem `erdos_87.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 87

*References:*
- [erdosproblems.com/87](https://www.erdosproblems.com/87)
- [Er95] Erdős, Paul, Some of my favourite problems in number theory, combinatorics, and geometry.
  Resenhas (1995), 165-186.
-/

section

open Filter

namespace Erdos87

/--
Let $0 < \epsilon < 1$. Is it true that, if $k$ is sufficiently large, then
$$R(G) > (1-\epsilon)^k R(k)$$
for every graph $G$ with chromatic number $\chi(G)=k$?

The restriction $\epsilon < 1$ excludes negative bases in $(1-\epsilon)^k$.

This problem is #12 in Ramsey Theory in the graphs problem collection.
-/
theorem _root_.eureka_erdos_87_parts_i :
    ∀ ε > (0 : ℝ), ε < 1 → ∀ᶠ k : ℕ in atTop,
      ∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.chromaticNumber = (k : ℕ∞) →
        (SimpleGraph.diagonalGraphRamsey G : ℝ) >
          (1 - ε) ^ k * (SimpleGraph.diagonalRamsey k : ℝ) := by
  sorry
