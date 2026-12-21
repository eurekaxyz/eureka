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

/-! Eureka open problem `oeis-24356`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/24356.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Determinant of Hankel matrix of the first $2n-1$ prime numbers

The determinant of the $n \times n$ Hankel matrix whose entries are the first $2n-1$ prime numbers.
The matrix $M$ has entries $M_{i, j} = p_{i+j}$ for $i, j \in \{0, \dots, n-1\}$,
where $p_k = \mathrm{Nat.nth\;Nat.Prime} (k)$ is the $k$-th prime starting at $p_0=2$.
$a(0)=1$ by convention.

*References:*
- [A024356](https://oeis.org/A024356)-/

section

namespace OeisA24356

/-- The determinant of the $n \times n$ Hankel matrix of primes. -/
noncomputable def a (n : ℕ) : ℤ :=
  Matrix.det (Matrix.of fun (i j : Fin n) ↦ (Nat.nth Nat.Prime (i.val + j.val) : ℤ))

/--
"I conjecture that $a(4)$ is the only zero. - _Jon Perry_, Mar 22 2004"

Stated as a biconditional: the claim that $a(4)$ is *the only* zero asserts both that $a(4) = 0$
and that no other index vanishes. A bare implication `a n = 0 → n = 4` would be satisfied
vacuously by a sequence with no zero at all. The existence direction is certified by `a_4`; the
uniqueness direction is the open part. -/
theorem _root_.eureka_oeis_24356 :
    ∀ n : ℕ, a n = 0 ↔ n = 4 := by
  sorry
