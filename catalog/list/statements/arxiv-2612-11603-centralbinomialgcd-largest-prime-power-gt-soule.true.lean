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

/-! Eureka open problem `arxiv-2612-11603-centralbinomialgcd-largest-prime-power-gt-soule`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2612.11603/CentralBinomialGcd.lean` at 5f895c05f41b, theorem `largest_prime_power_gt_soule`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The gcd of central binomial coefficients with coprime indices

For $n \ge 2$ let $p^e$ be the largest prime power not exceeding $n$, and let $b(n) = n - p^e$.
By a theorem of Granville, $b(n)$ is the least $b$ such that the binomial coefficients $C(n, k)$
with $b < k < n - b$ have a nontrivial common divisor. The range $b(n) < k < n - b(n)$ is the
*central band*. Write $B_1(n)$ for the set of $C(n, k)$ with $k$ in the central band and
$\gcd(n, k) = 1$.

Chung studies $\gcd B_1(n)$. Xiao et al. proved that the gcd over the whole central band is $p$.
Chung proves that for odd $n$ and for all sufficiently large $n$, the prime divisors of
$\gcd B_1(n)$ are $p$ and the prime divisors of $n$. The paper leaves three conjectures open, stated
below.

*Reference:* [arxiv/2612.11603](https://arxiv.org/abs/2612.11603)
**On the greatest common divisor of central binomial coefficients with coprime lower and upper
indices**
by *Chan-Liang Chung*
-/

section

namespace Arxiv.«2612.11603»

/-- The largest prime power not exceeding `n`. -/
noncomputable def largestPrimePower (n : ℕ) : ℕ :=
  sSup {m | m ≤ n ∧ IsPrimePow m}

/-- The prime $p$ with $p^e$ the largest prime power not exceeding `n`. -/
noncomputable def distinguishedPrime (n : ℕ) : ℕ :=
  (largestPrimePower n).minFac

/-- Soulé's threshold $b(n) = n - p^e$, where $p^e$ is the largest prime power not exceeding
`n`. -/
noncomputable def soule (n : ℕ) : ℕ :=
  n - largestPrimePower n

/-- The gcd of the binomial coefficients $C(n, k)$ with $b(n) < k < n - b(n)$ and
$\gcd(n, k) = 1$. -/
noncomputable def gcdCoprimeBand (n : ℕ) : ℕ :=
  ((Finset.Ioo (soule n) (n - soule n)).filter (Nat.Coprime n)).gcd (n.choose ·)

/--
For every $n \ge 2$ and every prime $q \le n$ other than $p$, the largest power of $q$ not exceeding
$n$ is greater than $b(n)$. The paper establishes this for all $n \le 4 \cdot 10^{18}$ using a
prime-gap bound together with a direct computation through $10^8$.
-/
theorem _root_.eureka_arxiv_2612_11603_centralbinomialgcd_largest_prime_power_gt_soule (n : ℕ) (hn : 2 ≤ n) (q s : ℕ) (hq : q.Prime) (hs : 1 ≤ s) (h₁ : q ^ s ≤ n) (h₂ : n < q ^ (s + 1)) (hqp : q ≠ distinguishedPrime n) :
    soule n < q ^ s := by
  sorry
