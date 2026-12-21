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

/-! Eureka open problem `oeis-212496-conjecture-6`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/212496.lean` at 5f895c05f41b, theorem `conjecture_6`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Partial sums of $(-1)^{k - \Omega(k)}$

The sequence $a(n) = \sum_{k=1}^n (-1)^{k - \Omega(k)}$, where $\Omega(k)$ is the total number of
prime factors of $k$ counted with multiplicity.

*References:*
- [A212496](https://oeis.org/A212496)
- [MoTr21] Mossinghoff, M. J. and Trudgian, T. S., *Oscillations in weighted arithmetic sums*.
  Int. J. Number Theory 17 (2021), 1697-1716. [arXiv:2007.14537](https://arxiv.org/abs/2007.14537)
-/

section

namespace OeisA212496

open scoped ArithmeticFunction.Omega

/-- $a(n) = \sum_{k=1}^n (-1)^{k - \Omega(k)}$. -/
def a (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.Icc 1 n, if (k + Ω k) % 2 = 0 then 1 else -1

/-- Auxiliary sequence $b(n) = \sum_{k=1}^n \frac{(-1)^{k - \Omega(k)}}{k}$. -/
def b (n : ℕ) : ℚ :=
  ∑ k ∈ Finset.Icc 1 n, (if (k + Ω k) % 2 = 0 then (1 : ℚ) else -1) / (k : ℚ)

/--
"He also guessed that $b(n) > -\log(\log(n))/\sqrt{n}$ for $n > 2008$."
- _Zhi-Wei Sun_, May 19 2012
-/
theorem _root_.eureka_oeis_212496_conjecture_6 (n : ℕ) (hn : 2008 < n) :
    -Real.log (Real.log (n : ℝ)) / Real.sqrt (n : ℝ) < (b n : ℝ) := by
  sorry
