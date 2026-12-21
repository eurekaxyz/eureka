/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `wiki-dickson-generalized-twin-primes`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/Dickson.lean` at 5f895c05f41b, theorem `generalized_twin_primes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Dickson's conjecture

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Dickson%27s_conjecture)
- [PrimePages glossary](https://t5k.org/glossary/xpage/DicksonsConjecture.html)
- [OEIS Wiki](https://oeis.org/wiki/Dickson%27s_conjecture)
- [MathWorld](https://mathworld.wolfram.com/DicksonsConjecture.html)
- [Leonard Eugene Dickson, *History of the Theory of Numbers, Vol. I: Divisibility and Primality*](https://archive.org/details/historyoftheoryo01dickuoft)
- [Arxiv](https://arxiv.org/pdf/0906.3850)
-/

section

open Polynomial
namespace Dickson

/-  ## Special cases -/

/--
**The generalized twin-prime conjecture**
For any positive integer $k$ there are infinitely many primes $p$ such that $p + 2k$ is prime.
-/
theorem _root_.eureka_wiki_dickson_generalized_twin_primes (k : ℕ) (hk : 0 < k) :
    Infinite {p : ℕ | p.Prime ∧ (p + 2 * k).Prime} := by
  sorry
