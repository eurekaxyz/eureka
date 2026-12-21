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

/-! Eureka open problem `kourovka-14-95`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/14_95.lean` at 5f895c05f41b, theorem `kourovka_14_95`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 14.95

by A. Jaikin-Zapirain

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 14.95.

- [LNW69] C. R. Leedham-Green, P. M. Neumann and J. Wiegold, *The breadth and the class of a
  finite $p$-group*, J. London Math. Soc. (2), 1 (1969), 409–420.
- [FNP81] W. Felsch, J. Neubüser and W. Plesken, *Space groups and groups of prime-power order.
  IV. Counterexamples to the class-breadth conjecture*, J. London Math. Soc. (2), 24 (1981),
  113–122.
-/

section

namespace Kourovka.«14.95»

/-- The negation of `eureka_kourovka_14_95`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_14_95_false :
    ¬ (∀ (P : Type) (_ : Group P), Finite P →
      ∀ p : ℕ, p.Prime → p ≠ 2 → IsPGroup p P →
        ∀ b : ℕ, (∀ x : P, (ConjClasses.mk x).carrier.ncard ≤ p ^ b) →
          Group.nilpotencyClass P ≤ b + 1) := by
  sorry
