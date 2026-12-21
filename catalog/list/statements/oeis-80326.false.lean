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

/-! Eureka open problem `oeis-80326`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/80326.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Denominator of $\sum_{k=1}^n k^{\mu(k)}$

The sequence $a(n)$ is the denominator of $\sum_{k=1}^n k^{\mu(k)}$, where $\mu$ is the
Möbius function.

*References:*
- [A080326](https://oeis.org/A080326)-/

section

namespace OeisA80326

open ArithmeticFunction

/-- $k^{\mu(k)}$ as a rational number. -/
def term (k : ℕ) : ℚ :=
  let mu := (moebius k : ℤ)
  if mu = 1 then k
  else if mu = 0 then 1
  else (1 : ℚ) / k

/-- Denominator of $\sum_{k=1}^n k^{\mu(k)}$. -/
def a (n : ℕ) : ℕ :=
  (∑ k ∈ Finset.Icc 1 n, term k).den

/-- The negation of `eureka_oeis_80326`: settling the problem the other way. -/
theorem _root_.eureka_oeis_80326_false :
    ¬ ({n : ℕ | a n = primorial n}.Infinite) := by
  sorry
