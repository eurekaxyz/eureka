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

/-! Eureka open problem `oeis-167918-conjecture-infinite`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/167918.lean` at 5f895c05f41b, theorem `conjecture_infinite`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest index $k > n$ such that $(p_k+p_{k+1})/(p_n+p_{n+1})$ is an integer $\ge 2$

*References:*
- [A167918](https://oeis.org/A167918)-/

section

namespace OeisA167918

/-- $P(i)$ is the $i$-th prime, 1-indexed. -/
noncomputable def P (i : ℕ) : ℕ := Nat.nth Nat.Prime (i - 1)

/-- $S(i) = p_i + p_{i+1}$. -/
noncomputable def S (i : ℕ) : ℕ := P i + P (i + 1)

/-- Smallest index $k > n$ such that $S(n) \mid S(k)$. -/
noncomputable def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else sInf { k : ℕ | k > n ∧ S n ∣ S k }

/--
Conjecture: the sequence is infinite, that is, for every $n \geq 1$ there is some $k > n$
with $S(n) \mid S(k)$, so that $a(n)$ is defined.
-/
theorem _root_.eureka_oeis_167918_conjecture_infinite (n : ℕ) (hn : n > 0) :
    ∃ k > n, S n ∣ S k := by
  sorry
