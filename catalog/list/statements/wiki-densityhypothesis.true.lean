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

/-! Eureka open problem `wiki-densityhypothesis`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/DensityHypothesis.lean` at 5f895c05f41b, theorem `density_hypothesis_zeta_zeros`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Density hypothesis for Riemann zeta zeros

For $\frac{1}{2} \le \sigma \le 1$ and $T \ge 2$, let $N(\sigma, T)$ count the zeros
$\rho = \beta + i\gamma$ of $\zeta(s)$ (with multiplicity) inside $\sigma \le \beta \le 1$ and
$0 < \gamma \le T$. (Classical sources often count $|\gamma| \le T$; by conjugate symmetry of
$\zeta(s)$ and nonvanishing on $\mathbb{R} \cap [1/2, 1]$, this differs only by a factor of $2$ and
leaves $O_\varepsilon$ bounds unchanged.) The Density Hypothesis states that
$N(\sigma, T) = O_\varepsilon(T^{2(1 - \sigma) + \varepsilon})$ uniformly over
$\frac{1}{2} \le \sigma \le 1$ for every $\varepsilon > 0$. Either the Riemann Hypothesis or
Lindelöf's hypothesis implies this estimate. Unconditional bounds of the shape
$N(\sigma, T) = O_\varepsilon(T^{A(\sigma)(1 - \sigma) + \varepsilon})$ were proved by Ingham
(1940) with $A(\sigma) = \frac{3}{2 - \sigma}$, Huxley (1972) with
$A(\sigma) = \frac{3}{3\sigma - 1}$, and Guth and Maynard (2024) with
$A(\sigma) = \frac{15}{5\sigma + 3}$; combining Ingham's bound for $\sigma \le \frac{7}{10}$ with
Guth and Maynard's bound for $\sigma \ge \frac{7}{10}$ yields the uniform exponent $\frac{30}{13}$.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Lindel%C3%B6f_hypothesis#The_density_hypothesis)
- A. E. Ingham, *On the estimation of $N(\sigma, T)$*, Quart. J. Math. Oxford Ser. **11** (1940),
  DOI: `10.1093/qmath/os-11.1.201`.
- M. N. Huxley, *On the difference between consecutive primes*, Invent. Math. **15** (1972),
  164–170.
- L. Guth and J. Maynard, *New large value estimates for Dirichlet polynomials*, arXiv:2405.20552
  (2024).
-/

section

namespace DensityHypothesis

/-- Multiplicity-weighted count $N(\sigma, T)$ of zeros of $\zeta(s)$ inside
$\{s \in \mathbb{C} \mid \sigma \le \operatorname{Re}(s) \le 1 \text{ and } 0 <
\operatorname{Im}(s) \le T\}$ (half the symmetric count $|\operatorname{Im}(s)| \le T$). -/
noncomputable abbrev zetaZeroCount (σ T : ℝ) : ℕ :=
  Complex.zeroCountOn riemannZeta
    {s : ℂ | σ ≤ s.re ∧ s.re ≤ 1 ∧ 0 < s.im ∧ s.im ≤ T}

/-- Density Hypothesis: for every $\varepsilon > 0$, there exists $C > 0$ such that
$N(\sigma, T) \le C \, T^{2(1 - \sigma) + \varepsilon}$ for all $\frac{1}{2} \le \sigma \le 1$
and $T \ge 2$. -/
theorem _root_.eureka_wiki_densityhypothesis (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ σ T : ℝ, 1 / 2 ≤ σ → σ ≤ 1 → 2 ≤ T →
      (zetaZeroCount σ T : ℝ) ≤ C * T ^ (2 * (1 - σ) + ε) := by
  sorry
