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

/-! Eureka open problem `wiki-cramerconjecture-cramer-conjecture-limsup-eq-one`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/CramerConjecture.lean` at 5f895c05f41b, theorem `cramer_conjecture.variants.limsup_eq_one`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Cramér's Conjecture on Prime Gaps

Write $p_n$ for the $n$-th prime (`Nat.nth Nat.Prime`, with $p_0 = 2$) and $g_n = p_{n+1} - p_n$
(`primeGap n`). Using an independent random prime heuristic, Harald Cramér [Cr36] conjectured in
1936 that $g_n = O((\log p_n)^2)$; his random model further predicts
$$\limsup_{n \to \infty} \frac{p_{n+1} - p_n}{(\log p_n)^2} = 1,$$
while numerical searches also test the strict inequality $g_n < (\log p_n)^2$ for $n \ge 4$
($p_n \ge 11$). Accounting for Helmut Maier's short-interval oscillations [Ma85] and small-prime
sieve factors, Andrew Granville [Gr95] conjectured instead that the limit superior is at least
$2 e^{-\gamma} \approx 1.1229$ (contradicting $\limsup = 1$). Unconditionally, Baker, Harman, and
Pintz [BHP01] proved $g_n = O(p_n^{0.525})$. See also `Erdos5`, `Erdos233`, `Andrica`, `Oppermann`,
and `Firoozbakht` (`Firoozbakht.firoozbakht_conjecture_consequence`).

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Cram%C3%A9r%27s_conjecture)
- [We31] E. Westzynthius (1931), Commentat. Phys.-Math. **5**, no. 25, 1–37.
- [Cr36] H. Cramér (1936), Acta Arith. **2**, no. 1, 23–46.
- [Ma85] H. Maier (1985), Michigan Math. J. **32**, no. 2, 221–225.
- [Gr95] A. Granville (1995), Scand. Actuar. J. **1995**, no. 1, 12–28.
- [BHP01] R. C. Baker, G. Harman, and J. Pintz (2001), Proc. London Math. Soc. (3) **83**, no. 3,
  532–562.
-/

section

open scoped Asymptotics

namespace CramerConjecture

/-- Cramér's normalized prime-gap ratio $\dfrac{p_{n+1} - p_n}{(\log p_n)^2}$. Since $p_n \ge 2$
for all $n \in \mathbb{N}$, the denominator $(\log p_n)^2$ is always strictly positive. -/
noncomputable def cramerRatio (n : ℕ) : ℝ :=
  (primeGap n : ℝ) / (Real.log (Nat.nth Nat.Prime n)) ^ 2

/-- **Cramér's Heuristic Limit-Superior Prediction**: $\limsup_{n \to \infty} g_n / (\log p_n)^2 =
1$. Rather than an explicit conjecture in [Cr36], this stronger statement comes from Cramér's
probabilistic prime model and contradicts `cramer_conjecture.variants.granville`
($2 e^{-\gamma} > 1$). -/
theorem _root_.eureka_wiki_cramerconjecture_cramer_conjecture_limsup_eq_one :
    (∀ ε : ℝ, 0 < ε → ∀ᶠ n in Filter.atTop, cramerRatio n ≤ 1 + ε) ∧
      (∀ ε : ℝ, 0 < ε → ∃ᶠ n in Filter.atTop, 1 - ε ≤ cramerRatio n) := by
  sorry
