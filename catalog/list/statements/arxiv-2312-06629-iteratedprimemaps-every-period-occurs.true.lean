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

/-! Eureka open problem `arxiv-2312-06629-iteratedprimemaps-every-period-occurs`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2312.06629/IteratedPrimeMaps.lean` at 5f895c05f41b, theorem `every_period_occurs`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# A family of iterated maps on natural numbers

For `k ≥ 1`, Das defines `φ_k : ℕ \ {1} → ℕ \ {1}` by `φ_k x = x + k` when `x` is prime and
`φ_k x =` the largest prime divisor of `x` when `x` is composite. Every orbit is eventually
periodic, and for fixed `k` there are only finitely many loops. Numerical evidence leads to two open
questions: the number of loops is unbounded in `k`, and every period `l ≥ 2` occurs for some prime
starting point and some `k`.

*Reference:* [A Family of Iterated Maps on Natural Numbers](https://arxiv.org/abs/2312.06629)

**A Family of Iterated Maps on Natural Numbers**
by *Angsuman Das*
-/

section

namespace Arxiv.«2312.06629»

/-- The map `φ_k` on integers `x ≥ 2`: `x + k` for a prime `x`, and the largest prime divisor of
`x` for a composite `x`. -/
def phi (k x : ℕ) : ℕ := if x.Prime then x + k else x.primeFactors.sup id

/-- The loops of `φ_k`: the sets `{x, φ_k x, φ_k² x, …}` for a periodic point `x ≥ 2`. -/
def loops (k : ℕ) : Set (Set ℕ) :=
  {c | ∃ x : ℕ, 2 ≤ x ∧ x ∈ Function.periodicPts (phi k) ∧
    c = Set.range fun n : ℕ => (phi k)^[n] x}

/-- For every `l ≥ 2`, there are a prime `p` and `k ≥ 1` such that the orbit of `p` under `φ_k` is
eventually periodic with period exactly `l`. -/
theorem _root_.eureka_arxiv_2312_06629_iteratedprimemaps_every_period_occurs :
    ∀ l : ℕ, 2 ≤ l → ∃ p : ℕ, p.Prime ∧ ∃ k : ℕ, 0 < k ∧
      ∃ n : ℕ, Function.minimalPeriod (phi k) ((phi k)^[n] p) = l := by
  sorry
