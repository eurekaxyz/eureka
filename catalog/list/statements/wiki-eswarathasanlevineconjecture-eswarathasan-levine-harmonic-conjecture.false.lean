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

/-! Eureka open problem `wiki-eswarathasanlevineconjecture-eswarathasan-levine-harmonic-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/EswarathasanLevineConjecture.lean` at 5f895c05f41b, theorem `eswarathasan_levine_harmonic_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Eswarathasan–Levine conjectures on harmonic numerators

Given a prime $p$, write $J_p$ for the set of indices $n \ge 1$ where $p$ divides the reduced
numerator of $H_n = \sum_{k=1}^n \frac{1}{k}$ (for instance $J_2 = \emptyset$ and
$J_3 = \{2, 7, 22\}$). Arulappah Eswarathasan and Eugene Levine (1991) showed that
$\{p - 1, p^2 - p, p^2 - 1\} \subseteq J_p$ whenever $p \ge 5$, called a prime $p \ge 5$ a
*harmonic prime* ([OEIS A092101](https://oeis.org/A092101)) when $J_p$ consists solely of those
three elements ($|J_p| = 3$), and conjectured both that every $J_p$ is finite and that infinitely
many harmonic primes exist. David W. Boyd (1994) confirmed finiteness of $J_p$ for all primes
$p \le 547$ aside from $83, 127, 397$ and proposed a $1 / e$ relative density heuristic for harmonic
primes.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Harmonic_number#Arithmetic_properties)
- [OEIS A092101](https://oeis.org/A092101)
- A. Eswarathasan and E. Levine (1991), Discrete Math. **91**, no. 3, 249–257.
- D. W. Boyd (1994), Experiment. Math. **3**, no. 4, 287–302.
-/

section

namespace EswarathasanLevineConjecture

/-- Indices $n \ge 1$ whose $n$-th harmonic sum $H_n$ has reduced numerator divisible by $p$.
The bound $1 \le n$ rules out $n = 0$, where `harmonic 0 = 0` has numerator $0$. -/
def harmonicNumDivisibleSet (p : ℕ) : Set ℕ :=
  {n : ℕ | 1 ≤ n ∧ (p : ℤ) ∣ (harmonic n).num}

/-- A prime $p \ge 5$ is a *harmonic prime* ([OEIS A092101](https://oeis.org/A092101)) if $J_p$ has
cardinality $3$, i.e. $J_p = \{p - 1, p^2 - p, p^2 - 1\}$. Note that $p = 3$ also satisfies
$|J_3| = 3$ via $J_3 = \{2, 7, 22\}$, so Boyd (1994) and [OEIS A092101](https://oeis.org/A092101)
require $5 \le p$; this single-prime convention does not affect
`eswarathasan_levine_harmonic_primes_infinite`. -/
def IsHarmonicPrime (p : ℕ) : Prop :=
  p.Prime ∧ 5 ≤ p ∧ (harmonicNumDivisibleSet p).ncard = 3

/-- The negation of `eureka_wiki_eswarathasanlevineconjecture_eswarathasan_levine_harmonic_conjecture`: settling the problem the other way. -/
theorem _root_.eureka_wiki_eswarathasanlevineconjecture_eswarathasan_levine_harmonic_conjecture_false :
    ¬ (∀ {p : ℕ} (hp : p.Prime), (harmonicNumDivisibleSet p).Finite) := by
  sorry
