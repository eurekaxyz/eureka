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

/-! Eureka open problem `wiki-skewesnumber-skewes-number-no-crossover-below-known-region`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/SkewesNumber.lean` at 5f895c05f41b, theorem `skewes_number.variants.no_crossover_below_known_region`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Skewes's Number and Sign Changes of $\pi(x) - \operatorname{li}(x)$

Let $\pi(x)$ count primes up to $x$ and let
$\operatorname{li}(x) = \operatorname{pv} \int_0^x \frac{dt}{\log t}$ (`Real.logIntegral`) denote
the Cauchy principal-value logarithmic integral. John Edensor Littlewood (1914) proved that
$\pi(x) - \operatorname{li}(x)$ reverses sign infinitely often, and Stanley Skewes (1933, 1955)
established the first explicit upper bounds for a crossover point. Analytic zero-free and
explicit-formula bounds show $\pi(x) < \operatorname{li}(x)$ for $2 \le x \le 10^{19}$ (Büthe
2015), while a crossing region near $e^{727.95133} \approx 1.3972 \times 10^{316}$ was located by
Bays–Hudson (2000, below $e^{727.95209}$), Saouter–Demichel (2010, below $e^{727.9513468}$), and
Saouter–Trudgian–Demichel (2015, below $e^{727.95134}$). Determining the least integer $n \ge 2$
with $\pi(n) > \operatorname{li}(n)$—and whether any crossing precedes the $e^{727.95133}$
region—remains open.

*References:*
- [Wikipedia: Skewes's number](https://en.wikipedia.org/wiki/Skewes%27s_number)
- [Wikipedia](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Prime_numbers)
- J. E. Littlewood, *Sur la distribution des nombres premiers*, C. R. Acad. Sci. **158**
  (1914), 1869–1872.
- S. Skewes, *On the difference $\pi(x) - \operatorname{li}(x)$*, J. London Math. Soc. **8**
  (1933), 277–283.
- S. Skewes, *On the difference $\pi(x) - \operatorname{li}(x)$ (II)*, Proc. London Math. Soc. (3)
  **5** (1955), 48–70.
- C. Bays and R. H. Hudson, *A new bound for the smallest $x$ with $\pi(x) > \operatorname{li}(x)$*,
  Math. Comp. **69** (2000), no. 231, 1285–1296.
- Y. Saouter and P. Demichel, *A sharp region where $\pi(x) - \operatorname{li}(x)$ is positive*,
  Math. Comp. **79** (2010), no. 272, 2395–2405.
- Y. Saouter, T. Trudgian, and P. Demichel, *A still sharper region where
  $\pi(x) - \operatorname{li}(x)$ is positive*, Math. Comp. **84** (2015), no. 295, 2433–2446.
- J. Büthe, *An analytic method for bounding $\psi(x)$*, Math. Comp. **87** (2018), no. 312,
  1991–2009 (`arXiv:1511.02032`, 2015).
-/

section

namespace SkewesNumber

/--
Does $\pi(n) \le \operatorname{li}(n)$ hold for every integer $n \ge 2$ below $e^{727.95132}$, so
that no crossover precedes the known crossing region near $e^{727.95133}$? The rounded threshold
$e^{727.95132}$ is a formalization choice lying just below the crossing interval.
-/
theorem _root_.eureka_wiki_skewesnumber_skewes_number_no_crossover_below_known_region :
    ∀ n : ℕ, 2 ≤ n → (n : ℝ) < Real.exp (72795132 / 100000) →
      (Nat.primeCounting n : ℝ) ≤ Real.logIntegral (n : ℝ) := by
  sorry
