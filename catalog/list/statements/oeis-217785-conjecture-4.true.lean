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

/-! Eureka open problem `oeis-217785-conjecture-4`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/217785.lean` at 5f895c05f41b, theorem `conjecture_4`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Smallest integer $s > n$ such that $1 + 2s + 3s^2 + \dots + n s^{n-1}$ is prime

For $n \ge 2$, $a(n)$ is the smallest integer $s > n$ such that the sum
$P_n(s) = \sum_{k=0}^{n-1} (k+1) s^k$ is a prime number.

*References:*
- [A217785](https://oeis.org/A217785)
- [Ch26] Y. Chen, *Formalized Results on Written on the Wall II, Erdős Problems 561 and 719,
  Tree Hitting-Time Asymmetry, and OEIS A217785 in Lean 4*,
  [yingchen066/lhd-extremal-graphs-lean](https://github.com/yingchen066/lhd-extremal-graphs-lean)
  (2026), registered as
  [PALOMAR-2026-12-04-000016](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-04-000016).
-/

section

namespace OeisA217785

/-- `polyP n s` is the sum $\sum_{k=0}^{n-1} (k+1) s^k$. -/
def polyP (n s : ℕ) : ℕ :=
  ∑ k ∈ Finset.range n, (k + 1) * s ^ k

open scoped Classical in
/-- Smallest integer $s > n$ such that `polyP n s` is prime,
or `none` if no such $s$ exists. -/
noncomputable def a (n : ℕ) : Option ℕ :=
  if ∃ s : ℕ, n < s ∧ Nat.Prime (polyP n s) then
    some (sInf {s : ℕ | n < s ∧ Nat.Prime (polyP n s)})
  else
    none

/-- The polynomial $s_n(x) = \sum_{k=0}^n (k+1) x^k$ over $\mathbb{Z}[x]$. -/
noncomputable def polyS (n : ℕ) : Polynomial ℤ :=
  ∑ k ∈ Finset.range (n + 1), Polynomial.C (k + 1 : ℤ) * Polynomial.X ^ k

/--
Conjecture: For $n \ge 1$, the polynomial $s_n(x) = \sum_{k=0}^n (k+1) x^k$ is
reducible modulo every prime if and only if $n$ has the form $8k(k+1)$ where $k$ is a
positive integer.
-/
theorem _root_.eureka_oeis_217785_conjecture_4 (n : ℕ) (hn : 1 ≤ n) :
    (∀ p : ℕ, p.Prime → ¬ Irreducible (Polynomial.map (Int.castRingHom (ZMod p)) (polyS n))) ↔
      ∃ k : ℕ, 0 < k ∧ n = 8 * k * (k + 1) := by
  sorry
