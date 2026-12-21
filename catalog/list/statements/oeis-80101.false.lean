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

/-! Eureka open problem `oeis-80101`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/80101.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of prime powers strictly between $n$-th prime and $(n+1)$-th prime

The sequence $a(n)$ is the number of prime powers $k$ strictly between the $n$-th prime $p_n$
and the $(n+1)$-th prime $p_{n+1}$: $p_n < k < p_{n+1}$.

*References:*
- [A080101](https://oeis.org/A080101)-/

section

namespace OeisA80101

open Finset

/-- Number of prime powers strictly between the $n$-th prime and the $(n+1)$-th prime. -/
noncomputable def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else
    let pn := Nat.nth Nat.Prime (n - 1)
    let pn1 := Nat.nth Nat.Prime n
    ((Ioo pn pn1).filter IsPrimePow).card

/-- The negation of `eureka_oeis_80101`: settling the problem the other way. -/
theorem _root_.eureka_oeis_80101_false :
    ¬ (∀ (n : ℕ), a n ≤ 2) := by
  sorry
