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

/-! Eureka open problem `oeis-234642`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/234642.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest $x$ such that $x \bmod \phi(x) = n$, or $0$ if no such $x$ exists

For $n \ge 0$, $a(n)$ is the smallest positive integer $x$ such that $x \bmod \phi(x) = n$, or $0$
if no such $x$ exists, where $\phi$ is Euler's totient function.

*References:*
- [A234642](https://oeis.org/A234642)
-/

section

namespace OeisA234642

/--
The predicate that $x > 0$ satisfies $x \bmod \phi(x) = n$.
-/
def ModTotientEq (n x : ℕ) : Prop :=
  0 < x.totient ∧ x % x.totient = n

instance (n x : ℕ) : Decidable (ModTotientEq n x) :=
  inferInstanceAs (Decidable (0 < x.totient ∧ x % x.totient = n))

/--
Smallest $x$ such that $x \bmod \phi(x) = n$, or $0$ if no such $x$ exists.
-/
noncomputable def a (n : ℕ) : ℕ :=
  sInf {x : ℕ | ModTotientEq n x}

/-- The negation of `eureka_oeis_234642`: settling the problem the other way. -/
theorem _root_.eureka_oeis_234642_false :
    ¬ (∀ (n : ℕ), 0 < a n) := by
  sorry
