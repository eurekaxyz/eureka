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

/-! Eureka open problem `oeis-238224`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/238224.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Pairs $\{j, k\}$ with $0 < j < k \le n$, $k \equiv 1 \pmod j$, and $\pi(jn) \mid \pi(kn)$

Let $\pi$ denote the prime counting function. The sequence $a(n)$ counts the number of pairs
$(j, k)$ with $0 < j < k \le n$ and $k \equiv 1 \pmod j$ such that $\pi(jn)$ divides $\pi(kn)$.

*References:*
- [A238224](https://oeis.org/A238224)
-/

section

namespace OeisA238224

/-- $a(n)$ is the number of pairs $(j, k)$ with $0 < j < k \le n$ and $k \equiv 1 \pmod j$
such that $\pi(j \cdot n)$ divides $\pi(k \cdot n)$. -/
def a (n : ℕ) : ℕ :=
  ∑ j ∈ Finset.Ico 1 n,
    ∑ q ∈ Finset.Icc 1 ((n - 1) / j),
      let k := j * q + 1
      if Nat.primeCounting (j * n) ∣ Nat.primeCounting (k * n) then 1 else 0

/-- The negation of `eureka_oeis_238224`: settling the problem the other way. -/
theorem _root_.eureka_oeis_238224_false :
    ¬ (∀ (n : ℕ) (hn : 1 < n), 0 < a n) := by
  sorry
