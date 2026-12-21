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

/-! Eureka open problem `wiki-sternprime-hardy-littlewood-conjecture-i-zero-allowed`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/SternPrime.lean` at 5f895c05f41b, theorem `hardy_littlewood_conjecture_I_zero_allowed`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Stern Primes

As recounted by Laurent Hodges (1993), Christian Goldbach proposed in a 1752 letter to Euler that
every odd integer greater than $1$ equals $p + 2 b^2$ with $b \ge 0$ (counting $1$ as prime); for
modern primes, its nontrivial content is the *Goldbach–Stern conjecture* that every odd composite
equals $p + 2 b^2$ with $p$ prime and $b \ge 1$. Moritz Abraham Stern (1856) refuted this via the
counterexamples $5777$ and $5993$ (`OEIS A060003`).

A prime $q$ admitting no decomposition $q = p + 2 b^2$ with $p$ prime and $b \ge 1$ is called a
*Stern prime* (`OEIS A042978`). Only eight examples are known ($2, 3, 17, 137, 227, 977, 1187$, and
$1493$); Euler noted heuristically that larger primes acquire more decompositions $p + 2 b^2$,
suggesting that Stern primes form a finite set and that $1493$ may be the largest.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Stern_prime)
- [OEIS A042978](https://oeis.org/A042978)
- M. A. Stern, *Sur une assertion de Goldbach relative aux nombres impairs*, Nouv. Ann. Math.
  **15** (1856), 23–24.
- L. Hodges, *A lesser-known Goldbach conjecture*, Math. Mag. **66** (1993), no. 1, 45–47.
-/

section

namespace SternPrime

/-- Predicate asserting that $n = p + 2 b^2$ for some prime $p$ and integer $b \ge 1$. -/
def HasPrimePlusTwiceSquare (n : ℕ) : Prop :=
  ∃ p b : ℕ, p.Prime ∧ 1 ≤ b ∧ n = p + 2 * b ^ 2

/-- Predicate asserting that $q$ is prime and fails `HasPrimePlusTwiceSquare`. -/
def IsSternPrime (q : ℕ) : Prop :=
  q.Prime ∧ ¬ HasPrimePlusTwiceSquare q

instance (n : ℕ) : Decidable (HasPrimePlusTwiceSquare n) :=
  decidable_of_iff (∃ b < n.sqrt + 1, 1 ≤ b ∧ 2 * b ^ 2 < n ∧ (n - 2 * b ^ 2).Prime) <| by
    unfold HasPrimePlusTwiceSquare
    constructor
    · rintro ⟨b, _, hb, hlt, hp⟩
      exact ⟨n - 2 * b ^ 2, b, hp, hb, by omega⟩
    · rintro ⟨p, b, hp, hb, rfl⟩
      have hp_pos : 0 < p := hp.pos
      have hb_sqrt : b ≤ (p + 2 * b ^ 2).sqrt := Nat.le_sqrt.mpr (by nlinarith)
      exact ⟨b, by omega, hb, by omega, by simpa using hp⟩

instance (q : ℕ) : Decidable (IsSternPrime q) :=
  inferInstanceAs (Decidable (q.Prime ∧ ¬ HasPrimePlusTwiceSquare q))

/--
The qualitative clause of Conjecture I in Hardy–Littlewood,
*Some problems of 'Partitio numerorum'; III*, §5.44, p. 49,
Acta Math. 44 (1923), doi:10.1007/BF02403921.
Problems.cc: <https://www.problems.cc/es/p/cVy3IF>.
Every sufficiently large odd integer is a prime plus twice a positive square.
The separate conjectured representation-count asymptotic is not included here.
-/
def EventuallyAllOddRepresentable : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, Odd n → HasPrimePlusTwiceSquare n

/-- Literal nonnegative-square reading of the catalogue's wording. -/
def EventuallyAllOddRepresentableZeroAllowed : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, Odd n → ∃ p b : ℕ, p.Prime ∧ n = p + 2 * b ^ 2

/-- The negation of `eureka_wiki_sternprime_hardy_littlewood_conjecture_i_zero_allowed`: settling the problem the other way. -/
theorem _root_.eureka_wiki_sternprime_hardy_littlewood_conjecture_i_zero_allowed_false :
    ¬ (EventuallyAllOddRepresentableZeroAllowed) := by
  sorry
