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

/-! Eureka open problem `wiki-brocardconjecture-brocard-conjecture-large-n`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/BrocardConjecture.lean` at 5f895c05f41b, theorem `brocard_conjecture.large_n`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Brocard's Conjecture

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Brocard%27s_conjecture)
- [Luan Alberto Ferreira, *Real exponential sums over primes and prime gaps*](https://arxiv.org/abs/2307.08725)
-/

section

open Finset Filter

namespace Brocard

/--
Brocard's conjecture holds for all sufficiently large $n$: between the squares of the $n$-th and
$(n + 1)$-th primes, there are at least four prime numbers.

Ferreira claimed this in arXiv:2307.08725v4, but Proposition 2.18 fails at $\lambda = 1/2$, so
the asymptotic statement remains open.
-/
theorem _root_.eureka_wiki_brocardconjecture_brocard_conjecture_large_n :
    ∀ᶠ n in atTop,
    letI prev := n.nth Nat.Prime;
    letI next := (n+1).nth Nat.Prime;
    4 ≤ ((Ioo (prev^2) (next^2)).filter Nat.Prime).card := by
  sorry
