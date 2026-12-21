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

set_option autoImplicit false

/-! Eureka open problem `wiki-lonelyrunnerconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/LonelyRunnerConjecture.lean` at 5f895c05f41b, theorem `lonely_runner_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Lonely runner conjecture

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Lonely_runner_conjecture)
- T. Tao, *Some remarks on the lonely runner conjecture*, Contrib. Discrete Math. 13 (2018), 1–31.
- V. Bonfioli, *The lonely runner conjecture for eight and nine runners: a kernel-checked proof*,
  https://github.com/ElVec1o/lonely-runner-eight-and-nine-runners,
  doi:10.5281/zenodo.24359604 (2026) (formalizing Rosenfeld, arXiv:2509.14111 and arXiv:2512.01912,
  and Trakulthongchai, arXiv:2511.22427).
- Y. Zhang, *Tight instances of the lonely runner conjecture: one-entry modifications and the
  growth of speeds*, arXiv:2608.13599 (2026).
- D. H. Silver, *Unconditional computer-assisted proofs and Lean 4 verification of the lonely
  runner conjecture up to 18 runners*, https://github.com/silverdavi/lonely-runner,
  doi:10.5281/zenodo.24641893 (2026).
-/

section

namespace LonelyRunnerConjecture

/--
Consider $n$ runners on a circular track of unit length. At the initial time
$t = 0$, all runners are at the same position and start to run; the runners'
speeds are constant, all distinct, and may be negative. A runner is said to be
lonely at time $t$ if they are at a distance (measured along the circle) of at
least $\frac 1 n$ from every other runner. The lonely runner conjecture states that each
runner is lonely at some time, no matter the choice of speeds.
-/
theorem _root_.eureka_wiki_lonelyrunnerconjecture (n : ℕ) (speed : Fin n ↪ ℝ) (lonely : Fin n → ℝ → Prop) (lonely_def : ∀ r t, lonely r t ↔ ∀ r2 : Fin n, r2 ≠ r → dist (t * speed r : UnitAddCircle) (t * speed r2) ≥ 1 / n) (r : Fin n) :
    ∃ t ≥ 0, lonely r t := by
  sorry
