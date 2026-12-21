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

/-! Eureka open problem `wiki-untouchablenumber`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/UntouchableNumber.lean` at 5f895c05f41b, theorem `unique_odd_untouchable_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Untouchable Numbers

A natural number $m$ is *untouchable* (or *nonaliquot*, OEIS A005114) when it lies outside the
range of the proper-divisor sum $s(n) = \sigma(n) - n = \sum_{d \mid n,\, d < n} d$; examples begin
at $2, 5$, and $52$.

Erdős (1973) proved that untouchable integers have positive lower asymptotic density (see also
`Erdos418.erdos_418.variants.sigma` in `FormalConjectures.ErdosProblems.«418»`), and Chen and Zhao
(2011) proved that at least $0.06 x + o(x)$ even integers below $x$ are untouchable, giving lower
asymptotic density at least $0.06$. Meanwhile, $5$ is conjectured to be the sole odd untouchable
integer: writing an even integer $2k > 6$ as $p + q$ for distinct primes $p \ne q$ gives
$s(p q) = 1 + p + q = 2k + 1$, ruling out every odd integer above $7$.

*References:*
- [Wikipedia: Untouchable number](https://en.wikipedia.org/wiki/Untouchable_number)
- [OEIS A005114](https://oeis.org/A005114)
- P. Erdős (1973), *Elem. Math.* **28**, 83–86.
- Y.-G. Chen and Q.-Q. Zhao (2011), *Publ. Math. Debrecen*, vol. 78, 439–442.
- R. K. Guy (2004), Section B10.
-/

section

namespace UntouchableNumber

/-- The negation of `eureka_wiki_untouchablenumber`: settling the problem the other way. -/
theorem _root_.eureka_wiki_untouchablenumber_false :
    ¬ (∀ {m : ℕ} (hodd : Odd m), m.IsUntouchable ↔ m = 5) := by
  sorry
