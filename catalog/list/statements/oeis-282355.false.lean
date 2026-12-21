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

/-! Eureka open problem `oeis-282355`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/282355.lean` at 5f895c05f41b, theorem `superprime_semiprime_representations`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sums of a prime with prime index and a semiprime

OEIS A282355 counts representations of an integer as a sum of a prime whose one-based prime
index is itself prime and a semiprime. A semiprime may be the square of a prime.

*References:*
- [A282355](https://oeis.org/A282355)
- [A006450](https://oeis.org/A006450)
- [A001358](https://oeis.org/A001358)
-/

section

namespace OeisA282355

/-- A prime whose position in the increasing list of primes is prime. -/
def IsSuperprime (p : ℕ) : Prop := p.Prime ∧ (Nat.primeCounting p).Prime

instance (p : ℕ) : Decidable (IsSuperprime p) := inferInstanceAs
  (Decidable (p.Prime ∧ (Nat.primeCounting p).Prime))

/-- The number of superprime summands $p \le n$ for which $n-p$ is semiprime. -/
def a (n : ℕ) : ℕ :=
  ((Finset.range (n + 1)).filter fun p => IsSuperprime p ∧ Nat.IsSemiprime (n - p)).card

/-- The negation of `eureka_oeis_282355`: settling the problem the other way. -/
theorem _root_.eureka_oeis_282355_false :
    ¬ (∀ n : ℕ, 527 < n → 0 < a n) := by
  sorry
