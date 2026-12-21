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

/-! Eureka open problem `erdos-1117`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1117.lean` at 5f895c05f41b, theorem `erdos_1117.part.b`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1117

*References:*
- [erdosproblems.com/1117](https://www.erdosproblems.com/1117)
- [GlPa24] Glücksam, Adi and Pardo-Simón, Leticia, An approximate solution to Erdős' maximum modulus
  points problem. J. Math. Anal. Appl. (2024), Paper No. 127768, 20.
- [Ha74] Hayman, W. K., Research problems in function theory: new problems. (1974), 155--180.
- [HePi68] Herzog, F. and Piranian, G., The counting function for points of maximum modulus. (1968),
  240--243.
-/

section

open Filter

namespace Erdos1117

/--
Is it possible for$$\liminf \nu(r)=\infty?$$

The second question is still open, although an 'approximate' affirmative answer is given by
Glücksam and Pardo-Simón [GlPa24].
-/
theorem _root_.eureka_erdos_1117 :
    ∃ f : ℂ → ℂ, Differentiable ℂ f ∧
    (¬ ∃ (c : ℂ) (n : ℕ), ∀ z, f z = c * z ^ n) ∧
    Tendsto (fun r : ℝ ↦ {z | ‖z‖ = r ∧ ‖f z‖ = sSup ((norm ∘ f) '' Metric.sphere 0 r)}.ncard)
      atTop atTop := by
  sorry
