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

/-! Eureka open problem `arxiv-1103-3808-multipleergodicaverages-problem-11-linear`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1103.3808/MultipleErgodicAverages.lean` at 5f895c05f41b, theorem `problem_11.variants.linear`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Pointwise convergence of multiple ergodic averages

*Reference:* [arxiv/1103.3808](https://arxiv.org/abs/1103.3808)
**Some open problems on multiple ergodic averages**
by *Nikos Frantzikinakis*, Section 5.1.3, Problem 11.

In the survey a system $(X, \mathcal{X}, \mu, T)$ is a probability space with an invertible
measure preserving transformation $T$. No ergodicity is assumed.

- [Bo90] J. Bourgain, *Double recurrence and almost sure convergence*, J. Reine Angew. Math. 404
  (1990), 140–161.
- [KMT22] B. Krause, M. Mirek and T. Tao, *Pointwise ergodic theorems for non-conventional
  bilinear polynomial averages*, Ann. of Math. (2) 195 (2022), 997–1109.
  [arXiv:2008.00857](https://arxiv.org/abs/2008.00857)
-/

section

open scoped Topology
open Filter MeasureTheory

namespace Arxiv.«1103.3808»

/-- The negation of `eureka_arxiv_1103_3808_multipleergodicaverages_problem_11_linear`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_1103_3808_multipleergodicaverages_problem_11_linear_false :
    ¬ (∀ {X : Type*} [MeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ] (T : X ≃ᵐ X) (hT : MeasurePreserving T μ μ) (d : ℕ) (a : Fin d → ℤ) (f : Fin d → X → ℂ) (hf : ∀ j, MemLp (f j) ⊤ μ), ∀ᵐ x ∂μ, ∃ L : ℂ, Tendsto (fun N : ℕ ↦ (N : ℂ)⁻¹ *
      ∑ n ∈ Finset.Icc 1 N, ∏ j, f j (((T.toEquiv : Equiv.Perm X) ^ (a j * (n : ℤ))) x))
      atTop (𝓝 L)) := by
  sorry
