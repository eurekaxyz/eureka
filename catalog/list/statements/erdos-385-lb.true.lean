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

/-! Eureka open problem `erdos-385-lb`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/385.lean` at 5f895c05f41b, theorem `erdos_385.variants.lb`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 385

*Reference:* [erdosproblems.com/385](https://www.erdosproblems.com/385)
-/

section

namespace Erdos385

open Filter

/-- Let $F(n) := \max\{m + p(m) \mid m < n \textrm{ composite}\}$ where $p(m)$ is the least
prime divisor of $m$. -/
noncomputable def F (n : ℕ) : ℕ := sSup {m + m.minFac | (m < n) (_ : m.Composite)}

/-- A question of Erdős, Eggleton, and Selfridge, who write that in fact it is possible that
this quantity is always at least $n+(1-o(1))\sqrt{n}$ -/
theorem _root_.eureka_erdos_385_lb :
    ∃ (e : ℕ → ℝ) (he : e =o[atTop] (1 : ℕ → ℝ)),
    ∀ n, n + (1 - e n) * √n ≤ F n := by
  sorry
