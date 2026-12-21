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

/-! Eureka open problem `oeis-247824`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/247824.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Least $m$ such that $m + n$ divides $\mathrm{prime}(m) + \mathrm{prime}(n)$

The sequence $a(n)$ is the least positive integer $m$ such that $m + n$ divides
$\mathrm{prime}(m) + \mathrm{prime}(n)$, where $\mathrm{prime}(k)$ denotes the $k$-th prime number
(with $\mathrm{prime}(1) = 2$).

*References:*
- [A247824](https://oeis.org/A247824)
-/

section

namespace OeisA247824

open Nat Set

/-- Least positive integer $m$ such that $m + n$ divides $\mathrm{prime}(m) + \mathrm{prime}(n)$.
If no such $m$ exists (or if $n = 0$), returns $0$. -/
noncomputable def a (n : ℕ) : ℕ :=
  if n = 0 then 0 else
  sInf { m : ℕ | 0 < m ∧ (m + n) ∣ (Nat.nth Nat.Prime (m - 1) + Nat.nth Nat.Prime (n - 1)) }

/-- The negation of `eureka_oeis_247824`: settling the problem the other way. -/
theorem _root_.eureka_oeis_247824_false :
    ¬ (∀ (n : ℕ) (hn : 0 < n), ({ m : ℕ | 0 < m ∧
      (m + n) ∣ (Nat.nth Nat.Prime (m - 1) + Nat.nth Nat.Prime (n - 1)) }).Nonempty) := by
  sorry
