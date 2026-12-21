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

/-! Eureka open problem `oeis-233864-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/233864.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Values $m = \sigma(k)$ ($0 < m < 2n$) with $2n - 1 - m$ and $2n - 1 + m$ prime

Let $\sigma$ denote the sum-of-divisors function. The sequence $a(n)$ counts the integers
$0 < m < 2n$ of the form $m = \sigma(k)$ ($k > 0$) such that $2n - 1 - m$ and $2n - 1 + m$ are
both prime.

*References:*
- [A233864](https://oeis.org/A233864)
-/

section

namespace OeisA233864

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/--
Number of integers $m$ with $0 < m < 2n$ such that $m = \sigma(k)$ for some $k > 0$,
and both $2n - 1 - m$ and $2n - 1 + m$ are prime, where $\sigma(k)$ is the sum of the positive
divisors of $k$.
-/
def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else
    let twiceN : ℕ := 2 * n
    let bigN : ℕ := twiceN - 1
    let kDomain : Finset ℕ := Finset.Ico 1 twiceN
    let sigmaValues : Finset ℕ := kDomain.image (σ 1)
    (sigmaValues.filter (fun m : ℕ =>
      m < bigN ∧
      (bigN - m).Prime ∧
      (bigN + m).Prime
    )).card

/-- The negation of `eureka_oeis_233864_conjecture_2`: settling the problem the other way. -/
theorem _root_.eureka_oeis_233864_conjecture_2_false :
    ¬ (∀ (n : ℕ) (hn : 0 < n), ∃ k, 0 < k ∧ k < 2 * n ∧ Nat.Prime (2 * n + σ 1 k)) := by
  sorry
