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

/-! Eureka open problem `arxiv-2110-04263-multiplicativepersistence`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2110.04263/MultiplicativePersistence.lean` at 5f895c05f41b, theorem `multiplicative_persistence_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Multiplicative persistence

Multiply the decimal digits of a natural number, then repeat. The multiplicative-persistence
conjecture says that a single digit is always reached in at most eleven steps.

*References:*
* Eric Brier, Christophe Clavier, Linda Gutsche, and David Naccache,
  [*The Multiplicative Persistence Conjecture Is True for Odd Targets*](
  https://arxiv.org/abs/2110.04263)
* [OEIS A003001](https://oeis.org/A003001)
-/

section

namespace Arxiv.«2110.04263»

/-- The product of the base-ten digits of a natural number, with zero mapped to zero. -/
def digitProduct : ℕ → ℕ
  | 0 => 0
  | n + 1 => (Nat.digits 10 (n + 1)).prod

/--
The multiplicative-persistence conjecture: every natural number reaches a single decimal digit
after at most eleven iterations of the digit-product map.

The bound is sharp: $277777788888899$ has multiplicative persistence eleven.

*Reference:* [arXiv:2110.04263](https://arxiv.org/abs/2110.04263)
-/
theorem _root_.eureka_arxiv_2110_04263_multiplicativepersistence :
    ∀ n : ℕ, ∃ k ≤ 11, (digitProduct^[k]) n < 10 := by
  sorry
