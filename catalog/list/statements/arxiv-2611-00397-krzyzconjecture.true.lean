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

set_option autoImplicit false

/-! Eureka open problem `arxiv-2611-00397-krzyzconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2611.00397/KrzyzConjecture.lean` at 5f895c05f41b, theorem `krzyz_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Krzyż's conjecture

If $f$ is holomorphic on the unit disc, bounded in modulus by one, and has no zeros, then Krzyż's
conjecture says that every Taylor coefficient of positive order has modulus at most $2 / e$. The
bound is attained by $\exp(-(1 - z^n) / (1 + z^n))$. The conjecture is known for the first few
coefficients, and the cited paper treats the seventh.

*Reference:* [arxiv/2611.00397](https://arxiv.org/abs/2611.00397)
**Krzyż's conjecture for the seventh coefficient**
by *Xiaohui Xie*
-/

section

namespace Arxiv.«2611.00397»

/-- **Krzyż's conjecture.** A zero-free holomorphic function on the unit disc bounded by one has
all Taylor coefficients of positive order bounded in modulus by $2 / e$. -/
theorem _root_.eureka_arxiv_2611_00397_krzyzconjecture {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (Metric.ball 0 1)) (hbound : ∀ z ∈ Metric.ball (0 : ℂ) 1, ‖f z‖ ≤ 1) (hne : ∀ z ∈ Metric.ball (0 : ℂ) 1, f z ≠ 0) {n : ℕ} (hn : 1 ≤ n) :
    ‖iteratedDeriv n f 0‖ / n.factorial ≤ 2 / Real.exp 1 := by
  sorry
