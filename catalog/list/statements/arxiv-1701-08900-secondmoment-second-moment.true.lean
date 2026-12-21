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

/-! Eureka open problem `arxiv-1701-08900-secondmoment-second-moment`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1701.08900/SecondMoment.lean` at 5f895c05f41b, theorem `second_moment`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Pittel's second-moment conjecture for nearly balanced markets

*Reference:* B. Pittel, [On Likely Solutions of the Stable Matching Problem with Unequal Numbers
of Men and Women](https://arxiv.org/abs/1701.08900) (2017), unnumbered conjecture on
[page 7](https://arxiv.org/pdf/1701.08900#page=7), following Theorem 1.3.

There are $n$ firms and $n+d_n$ workers with complete independent uniform strict preferences.
Every partner is preferable to being unmatched.
-/

section

open Filter
open scoped Topology

namespace Arxiv.«1701.08900»

open StableMarriage.Unbalanced

/--
Pittel conjectures that if $d_n \ge 1$ and $d_n/n \to 0$, then the second moment of the number
$S_n$ of stable matchings is $O((\mathbb{E}[S_n])^2)$. The bound may depend on the sequence $d_n$.
-/
theorem _root_.eureka_arxiv_1701_08900_secondmoment_second_moment (d : ℕ → ℕ) (hd : ∀ n, 1 ≤ d n) (hd_limit : Tendsto (fun n ↦ (d n : ℝ) / n) atTop (𝓝 0)) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop,
      secondMomentNumStableMatchings n (n + d n) ≤
        C * (expectedNumStableMatchings n (n + d n)) ^ 2 := by
  sorry
