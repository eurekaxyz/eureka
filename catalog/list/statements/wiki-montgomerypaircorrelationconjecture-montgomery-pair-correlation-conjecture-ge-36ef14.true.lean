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

/-! Eureka open problem `wiki-montgomerypaircorrelationconjecture-montgomery-pair-correlation-conjecture-ge-36ef14`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/MontgomeryPairCorrelationConjecture.lean` at 5f895c05f41b, theorem `montgomery_pair_correlation_conjecture.variants.general_interval`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Montgomery's GUE pair correlation conjecture for zeta zeros

Hugh L. Montgomery (1973) studied vertical spacings among critical-line zeros $1/2 + i\gamma$ of
$\zeta(s)$ assuming `RiemannHypothesis`, observing with Freeman Dyson that their predicted two-point
density matches Gaussian Unitary Ensemble (GUE) eigenvalue pair statistics. Counting positive
ordinates $0 < \gamma, \gamma' \le T$ with multiplicity, Montgomery conjectured that for fixed
$0 < \alpha < \beta$,
$$\lim_{T \to \infty}
  \frac{\#\left\{(\gamma, \gamma') \in (0, T]^2 :
    \frac{2\pi\alpha}{\log T} \le \gamma - \gamma' \le \frac{2\pi\beta}{\log T}\right\}}
  {\frac{T}{2\pi} \log T}
  = \int_\alpha^\beta \left(1 - \operatorname{sinc}(\pi u)^2\right) du,$$
and more generally for all $\alpha \le \beta$ with an added point-mass term $\mathbf{1}_{0 \in
[\alpha, \beta]}$.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Montgomery%27s_pair_correlation_conjecture)
- H. L. Montgomery, *The pair correlation of zeros of the zeta function*, Proc. Sympos. Pure Math.
  **24**, Amer. Math. Soc., 1973, 181–193.
-/

section

namespace MontgomeryPairCorrelationConjecture

/-- Order of vanishing of $\zeta(s)$ at $s = 1/2 + i\gamma$ ($0$ when
$\zeta(1/2 + i\gamma) \neq 0$). -/
noncomputable def zetaCriticalZeroMultiplicity (γ : ℝ) : ℕ :=
  Complex.zeroCountOn riemannZeta {(1 / 2 : ℂ) + Complex.I * (γ : ℂ)}

/-- Multiplicity-weighted count of ordered ordinate pairs $(\gamma_1, \gamma_2) \in (0, T]^2$ of
critical-line zeros of $\zeta(s)$ satisfying
$\frac{2\pi\alpha}{\log T} \le \gamma_1 - \gamma_2 \le \frac{2\pi\beta}{\log T}$. -/
noncomputable def zetaPairCorrelationCount (T α β : ℝ) : ℕ :=
  ∑ᶠ γ₂ ∈ Set.Ioc 0 T,
    zetaCriticalZeroMultiplicity γ₂ *
      Complex.zeroCountOn riemannZeta
        {s : ℂ | s.re = 1 / 2 ∧ s.im ∈ Set.Ioc 0 T ∧
          2 * Real.pi * α / Real.log T ≤ s.im - γ₂ ∧
          s.im - γ₂ ≤ 2 * Real.pi * β / Real.log T}

/-- Dyson–Montgomery GUE two-point correlation kernel $1 - \operatorname{sinc}(\pi u)^2$,
continuously extended by `0` at $u = 0$. -/
noncomputable def guePairKernel (u : ℝ) : ℝ :=
  1 - Real.sinc (Real.pi * u) ^ 2

open scoped Classical in
/-- General-interval form of Montgomery's Pair Correlation Conjecture: given `RiemannHypothesis`,
for any fixed $\alpha \le \beta$, the normalized pair count converges to
$\int_\alpha^\beta \left(1 - \operatorname{sinc}(\pi u)^2\right) du + \mathbf{1}_{0 \in [\alpha,
\beta]}$ as $T \to \infty$. -/
theorem _root_.eureka_wiki_montgomerypaircorrelationconjecture_montgomery_pair_correlation_conjecture_ge_36ef14 (hRH : RiemannHypothesis) (α β : ℝ) (hαβ : α ≤ β) :
    Filter.Tendsto
      (fun T : ℝ => (zetaPairCorrelationCount T α β : ℝ) / ((T / (2 * Real.pi)) * Real.log T))
      Filter.atTop
      (nhds ((∫ u in α..β, guePairKernel u) + if (0 : ℝ) ∈ Set.Icc α β then 1 else 0)) := by
  sorry
