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

/-! Eureka open problem `wiki-descartesnumber`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/DescartesNumber.lean` at 5f895c05f41b, theorem `descartes_number_unique`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Descartes Numbers

A *Descartes number* (or spoof odd perfect integer) is an odd integer $n = m \cdot w$ where $w$ is
composite (`Nat.Composite`), $\gcd(m, w) = 1$, and $\sigma_1(m)(w + 1) = 2 m w$, so treating $w$ as
a prime factor would yield $\sigma_1(n) = 2n$. René Descartes (1638) found
$$D = 3^2 \cdot 7^2 \cdot 11^2 \cdot 13^2 \cdot 22021 = 198{,}585{,}576{,}189,$$
with composite spoof factor $22021 = 19^2 \cdot 61$; no further example is known [KW91]. Banks,
Güloğlu, Nevans, and Saidak [BGNS08] proved that $D$ is the unique cube-free Descartes integer with
fewer than seven distinct prime divisors and that every cube-free Descartes integer coprime to $3$
has over $10^6$ distinct prime divisors; Tóth [To21] showed that any other Descartes factorization
$n = m \cdot w \ne D$ satisfies $m > 10^{12}$.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Descartes_number)
- [KW91] V. Klee and S. Wagon (1991), Dolciani Math. Expositions **11**, Math. Assoc. America.
- [BGNS08] W. D. Banks, A. M. Güloğlu, C. W. Nevans, and F. Saidak (2008), CRM Proc. Lecture Notes
  **46**, Amer. Math. Soc., 167–173.
- [To21] L. Tóth (2021), Comput. Methods Sci. Technol. **27**, no. 1, 25–31.
-/

section

namespace DescartesNumber

open scoped ArithmeticFunction.sigma

/-- Descartes's 1638 example $3^2 \cdot 7^2 \cdot 11^2 \cdot 13^2 \cdot 22021 =
198{,}585{,}576{,}189$. -/
def descartesExample : ℕ := 198585576189

/-- `(m, w)` is a Descartes factorization if $w$ is composite (`Nat.Composite`), $m \cdot w$ is odd,
$\gcd(m, w) = 1$, and $\sigma_1(m)(w + 1) = 2 m w$ (which together force $m > 1$). -/
def IsDescartesFactorization (m w : ℕ) : Prop :=
  w.Composite ∧ Odd (m * w) ∧ Nat.Coprime m w ∧ σ 1 m * (w + 1) = 2 * m * w

/-- `IsDescartesNumber n` holds when $n = m \cdot w$ for some `IsDescartesFactorization m w`. -/
def IsDescartesNumber (n : ℕ) : Prop :=
  ∃ m w : ℕ, n = m * w ∧ IsDescartesFactorization m w

/-- The negation of `eureka_wiki_descartesnumber`: settling the problem the other way. -/
theorem _root_.eureka_wiki_descartesnumber_false :
    ¬ (∀ n : ℕ, IsDescartesNumber n → n = descartesExample) := by
  sorry
