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

/-! Eureka open problem `erdos-461`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/461.lean` at 5f895c05f41b, theorem `erdos_461`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 461

*References:*
- [erdosproblems.com/461](https://www.erdosproblems.com/461)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial number
  theory*. Monographies de L'Enseignement Mathematique (1980).
-/

section

namespace Erdos461

/-- The $t$-smooth component $s_t(n)$ of $n$: the product of all primes $p < t$ dividing $n$,
counted with multiplicity. -/
def smoothComponent (t n : ℕ) : ℕ :=
  (n.primeFactorsList.filter (· < t)).prod

/-- The number $f(n,t)$ of distinct values of $s_t(m)$ for $m \in [n+1, n+t]$. -/
def f (n t : ℕ) : ℕ :=
  ((Finset.Icc (n + 1) (n + t)).image (smoothComponent t)).card

/--
Let $s_t(n)$ be the $t$-smooth component of $n$ - that is, the product of all primes $p$ (with
multiplicity) dividing $n$ such that $p<t$. Let $f(n,t)$ count the number of distinct possible
values for $s_t(m)$ for $m\in [n+1,n+t]$. Is it true that
$$f(n,t)\gg t$$
(uniformly, for all $t$ and $n$)?

Erdős and Graham report they can show
$$f(n,t) \gg \frac{t}{\log t}.$$
-/
theorem _root_.eureka_erdos_461 :
    ∃ c : ℝ, 0 < c ∧ ∀ n t : ℕ, c * (t : ℝ) ≤ (f n t : ℝ) := by
  sorry
