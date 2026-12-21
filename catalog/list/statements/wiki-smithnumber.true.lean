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

/-! Eureka open problem `wiki-smithnumber`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/SmithNumber.lean` at 5f895c05f41b, theorem `infinite_smith_brothers`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# McDaniel's Theorem on Smith Numbers and the Smith Brothers Problem

Coined by Albert Wilansky (1982), a base-$b$ *Smith number* ($b \ge 2$; `OEIS A006753` for $b = 10$)
is a composite integer $n$ whose base-$b$ digit sum matches the total base-$b$ digit sum across its
prime factors with multiplicity.

Wayne L. McDaniel (1987) proved that base-$10$ Smith numbers form an infinite set. Adjacent
base-$10$ Smith numbers $(n, n + 1)$—beginning at $(728, 729)$—form *Smith brothers* (the least
starting term of $k$ consecutive base-$10$ Smith numbers is `OEIS A059754`); whether infinitely many
pairs of Smith brothers exist remains open.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Smith_number)
- [OEIS A006753](https://oeis.org/A006753)
- [OEIS A059754](https://oeis.org/A059754)
- A. Wilansky, *Smith numbers*, Two-Year Coll. Math. J. **13** (1982), no. 1, 21.
- W. L. McDaniel, *The existence of infinitely many k-Smith numbers*, Fibonacci Quart. **25**
  (1987), no. 1, 76–80.
-/

section

namespace SmithNumber

/-- Base-$b$ digit sum of $n$. -/
def digitSum (b n : ℕ) : ℕ :=
  (Nat.digits b n).sum

/-- Total base-$b$ digit sum across the prime factors of $n$ counted with multiplicity. -/
def primeFactorsDigitSum (b n : ℕ) : ℕ :=
  (n.primeFactorsList.map (digitSum b)).sum

/-- Predicate asserting that $n$ is composite and its base-$b$ digit sum ($b \ge 2$) matches
`primeFactorsDigitSum b n`. -/
def IsSmithNumber (b n : ℕ) : Prop :=
  2 ≤ b ∧ n.Composite ∧ digitSum b n = primeFactorsDigitSum b n

instance (b n : ℕ) : Decidable (IsSmithNumber b n) :=
  inferInstanceAs (Decidable (2 ≤ b ∧ n.Composite ∧ digitSum b n = primeFactorsDigitSum b n))

/--
Do infinitely many consecutive base-$10$ Smith-number pairs $(n, n + 1)$ (Smith brothers) exist?
-/
theorem _root_.eureka_wiki_smithnumber :
    {n : ℕ | IsSmithNumber 10 n ∧ IsSmithNumber 10 (n + 1)}.Infinite := by
  sorry
