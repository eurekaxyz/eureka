/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-364`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/364.lean` at 5f895c05f41b, theorem `erdos_364`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 364

*Reference:* [erdosproblems.com/364](https://www.erdosproblems.com/364)

*Claimed proof:*
- [OAI26] OpenAI, *The Erdős–Mollin–Walsh conjecture and gaps in powerful progressions*,
  OpenAI Math Release preprint (December 2026, not yet refereed),
  [preprint](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/paper.pdf).
  Theorem 1.1 states that if $n - d$, $n$, $n + d$ are powerful with $n > d > 0$, then $d \ge 3$.
  The case $d = 1$ is `erdos_364`. There is no Lean proof.
-/

section

open Nat

namespace Erdos364

/--
There is no consecutive triple of powerful numbers.

OpenAI has announced a proof [OAI26] (preprint, not yet refereed).
-/
theorem _root_.eureka_erdos_364 :
    ¬ ∃ (n : ℕ), Powerful n ∧ Powerful (n + 1) ∧ Powerful (n + 2) := by
  sorry
