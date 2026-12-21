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

/-! Eureka open problem `wiki-colossallyabundantnumber-alaoglu-erdos-prime-powers-rational-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/ColossallyAbundantNumber.lean` at 5f895c05f41b, theorem `alaoglu_erdos_prime_powers_rational_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Alaoglu–Erdős Conjectures on Colossally Abundant Numbers

On Wikipedia and in [OEIS A004490](https://oeis.org/A004490) ($2, 6, 12, 60, 120, 360, \dots$), an
integer $n > 1$ is called *colossally abundant* when some $\varepsilon > 0$ satisfies
$\sigma_1(n) / n^{1+\varepsilon} \ge \sigma_1(k) / k^{1+\varepsilon}$ for every $k > 1$. In their
1944 introduction [AE44, p. 448], Alaoglu and Erdős instead required $\ge$ for $1 \le m < n$ and
strict $>$ for $m > n$, selecting the greatest maximizer at $\varepsilon$. By contrast, the
inequalities on [AE44, p. 455] and the prime-exponent formula of [AE44, Theorem 10, p. 455] (where
$[x]$ denotes the largest integer $< x$) select the least maximizer ($>$ for $1 \le m < n$ and
$\ge$ for $m > n$, formalized as `IsAlaogluErdosColossallyAbundant` below), which defines the same
set as $\varepsilon > 0$ varies. Alaoglu and Erdős [AE44] predicted that consecutive colossally
abundant integers always differ by a prime factor, reducing this claim to showing that
$p^x, q^x \in \mathbb{Q}$ with distinct primes $p \ne q$ forces $x \in \mathbb{Z}$ (cf.
`Exponentials.four_exponentials_conjecture`). Combined with the six exponentials theorem of Lang
[La66] and Ramachandra [Ra68] (communicated for prime bases by Siegel in [AE44, p. 455]), [AE44]
yields unconditionally that consecutive [AE44] colossally abundant integers have prime or
squarefree-semiprime ratio, and that at most four integers $n > 1$ share any maximizer exponent
$\varepsilon > 0$ (studied further by Erdős and Nicolas [EN75]).

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Colossally_abundant_number)
- [AE44] L. Alaoglu and P. Erdős (1944), Trans. Amer. Math. Soc. **56**, 448–469.
- [La66] S. Lang (1966), *Introduction to Transcendental Numbers*, Addison-Wesley, Reading, Mass.
- [Ra68] K. Ramachandra (1968), Acta Arith. **14**, 65–72, 73–88.
- [EN75] P. Erdős and J.-L. Nicolas (1975), Bull. Soc. Math. France **103**, 65–90.
-/

section

namespace ColossallyAbundantNumber

open scoped ArithmeticFunction.sigma

/-- `IsColossallyAbundant n` holds when $n > 1$ maximizes $\sigma_1(k) / k^{1+\varepsilon}$ across
all $k > 1$ at some real exponent $\varepsilon > 0$. Because $n = 2$ uniquely dominates every
$k > 2$ whenever $\varepsilon > \log_2(3/2)$, restricting to $k > 1$ yields the same sequence
([OEIS A004490](https://oeis.org/A004490)) as maximizing over $k \ge 1$. -/
def IsColossallyAbundant (n : ℕ) : Prop :=
  1 < n ∧ ∃ ε : ℝ, 0 < ε ∧
    ∀ k : ℕ, 1 < k →
      (σ 1 k : ℝ) / (k : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)

/-- `AreConsecutiveColossallyAbundant m n` holds when $m < n$ both satisfy `IsColossallyAbundant`
and no integer strictly between them does. -/
def AreConsecutiveColossallyAbundant (m n : ℕ) : Prop :=
  m < n ∧ IsColossallyAbundant m ∧ IsColossallyAbundant n ∧
    ∀ k : ℕ, m < k → k < n → ¬ IsColossallyAbundant k

/-- `IsAlaogluErdosColossallyAbundant n` holds when $n > 1$ is the least maximizer of
$\sigma_1(m) / m^{1+\varepsilon}$ at some $\varepsilon > 0$:
$\sigma_1(m) / m^{1+\varepsilon} < \sigma_1(n) / n^{1+\varepsilon}$ for $1 \le m < n$ and
$\sigma_1(m) / m^{1+\varepsilon} \le \sigma_1(n) / n^{1+\varepsilon}$ for $m > n$, matching the
inequalities on [AE44, p. 455] and the prime-exponent formula
$k_q(\varepsilon) = [\log((q^{1+\varepsilon} - 1) / (q^\varepsilon - 1)) / \log q] - 1$ of
[AE44, Theorem 10, p. 455], where $[x]$ denotes the largest integer $< x$ (giving $j - 2$ rather
than $\lfloor j \rfloor - 1 = j - 1$ at an integer $j$, thus choosing $q^{j-2}$ over $q^{j-1}$). By
contrast, [AE44, p. 448] imposes $\le$ on $1 \le m < n$ and $<$ on $m > n$ (picking the greatest
maximizer), whereas Wikipedia's `IsColossallyAbundant` uses $\le$ on both sides. Since
$\sigma_1(m) / m^{1+\varepsilon} \to 0$ as $m \to \infty$ uniformly on compact subsets of
$(0, \infty)$, only finitely many $m$ can contend near a given $\varepsilon$: nudging
$\varepsilon$ upward turns any least maximizer into the sole maximizer, while nudging
$\varepsilon$ downward isolates any greatest maximizer, so both one-sided definitions yield the
exact same set of integers as $\varepsilon > 0$ ranges over $(0, \infty)$. -/
def IsAlaogluErdosColossallyAbundant (n : ℕ) : Prop :=
  1 < n ∧ ∃ ε : ℝ, 0 < ε ∧
    (∀ m : ℕ, 1 ≤ m → m < n →
      (σ 1 m : ℝ) / (m : ℝ) ^ (1 + ε) < (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε)) ∧
    (∀ m : ℕ, n < m →
      (σ 1 m : ℝ) / (m : ℝ) ^ (1 + ε) ≤ (σ 1 n : ℝ) / (n : ℝ) ^ (1 + ε))

/-- `AreConsecutiveAlaogluErdosColossallyAbundant m n` holds when $m < n$ both satisfy
`IsAlaogluErdosColossallyAbundant` and no integer strictly between them does; because the
least-maximizer convention of [AE44, p. 455] and the greatest-maximizer convention of
[AE44, p. 448] define the same set across $\varepsilon > 0$, both notions of consecutiveness
coincide. -/
def AreConsecutiveAlaogluErdosColossallyAbundant (m n : ℕ) : Prop :=
  m < n ∧ IsAlaogluErdosColossallyAbundant m ∧ IsAlaogluErdosColossallyAbundant n ∧
    ∀ k : ℕ, m < k → k < n → ¬ IsAlaogluErdosColossallyAbundant k

/-- **Alaoglu–Erdős Rational Prime-Powers Conjecture** [AE44]: if $p \ne q$ are primes and
$x \in \mathbb{R}$ satisfies $p^x \in \mathbb{Q}$ and $q^x \in \mathbb{Q}$, then
$x \in \mathbb{Z}$. -/
theorem _root_.eureka_wiki_colossallyabundantnumber_alaoglu_erdos_prime_powers_rational_conjecture (p q : ℕ) (x : ℝ) (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (hr₁ : ∃ r₁ : ℚ, (p : ℝ) ^ x = r₁) (hr₂ : ∃ r₂ : ℚ, (q : ℝ) ^ x = r₂) :
    ∃ k : ℤ, x = k := by
  sorry
