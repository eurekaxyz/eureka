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

/-! Eureka open problem `oeis-236097`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/236097.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of $0 < k < n-2$ with $p = \phi(k) + \phi(n-k)/2 + 1$ and $p_p - p \pm 1$ prime

Let $\phi$ denote Euler's totient function and $p_m$ denote the $m$-th prime number.
The sequence $a(n)$ counts the number of integers $0 < k < n - 2$ such that
$p = \phi(k) + \phi(n-k)/2 + 1$, $p_p - p - 1$, and $p_p - p + 1$ are all prime.

*References:*
- [A236097](https://oeis.org/A236097)
-/

section

namespace OeisA236097

/-- $a(n)$ is the number of integers $0 < k < n-2$ such that $p = \phi(k) + \phi(n-k)/2 + 1$,
$\operatorname{prime}(p) - p - 1$, and $\operatorname{prime}(p) - p + 1$ are all prime. -/
noncomputable def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Ico 1 (n - 2),
    let p := k.totient + (n - k).totient / 2 + 1
    let pPrime := Nat.nth Nat.Prime (p - 1)
    if p.Prime ∧ (pPrime - p - 1).Prime ∧ (pPrime - p + 1).Prime then 1 else 0

/-- The negation of `eureka_oeis_236097`: settling the problem the other way. -/
theorem _root_.eureka_oeis_236097_false :
    ¬ (∀ (n : ℕ) (hn : 31 < n), 0 < a n) := by
  sorry
