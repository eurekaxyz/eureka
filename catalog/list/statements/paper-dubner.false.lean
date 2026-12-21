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

/-! Eureka open problem `paper-dubner`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/Dubner.lean` at 5f895c05f41b, theorem `dubner_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Dubner's conjecture

*Reference*: [Every even number greater than 4208 is the sum of two t-primes](https://scispace.com/pdf/twin-prime-conjectures-3icaxy6b0m.pdf)
by *Harvey Dubner*.
-/

section

namespace DubnerConjecture

/--
A twin prime is a prime number that has a prime gap of 2, meaning either p - 2 or p + 2
is also prime.
-/
def IsTwinPrime (p : ℕ) : Prop :=
  p.Prime ∧ ((p - 2).Prime ∨ (p + 2).Prime)

/-- The negation of `eureka_paper_dubner`: settling the problem the other way. -/
theorem _root_.eureka_paper_dubner_false :
    ¬ (∀ (n : ℕ) (hn : 4208 < n) (h : Even n), ∃ p q : ℕ,
      IsTwinPrime p ∧
      IsTwinPrime q ∧
      p + q = n) := by
  sorry
