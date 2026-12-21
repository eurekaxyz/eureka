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

/-! Eureka open problem `erdos-201-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/201.lean` at 5f895c05f41b, theorem `erdos_201.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 201

*Reference:* [erdosproblems.com/201](https://www.erdosproblems.com/201)
-/

section

namespace Erdos201

open Filter
open scoped Topology

/-- $R_k(N)$ is the largest size of a progression-free subset of $\{1,\ldots,N\}$. -/
noncomputable def R (k N : ℕ) : ℕ :=
  (Finset.Icc (1 : ℤ) N).maxAPFreeCard k

/-- $G_k(N)$ is the sharp progression-free subset-size guarantee for arbitrary
sets of $N$ integers. -/
noncomputable def G (k N : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ s : Finset ℤ, s.card = N ∧ s.maxAPFreeCard k = m}

/-- The negation of `eureka_erdos_201_parts_ii`: settling the problem the other way. -/
theorem _root_.eureka_erdos_201_parts_ii_false :
    ¬ (Tendsto (fun N : ℕ => (R 3 N : ℝ) / (G 3 N : ℝ)) atTop (𝓝 1)) := by
  sorry
