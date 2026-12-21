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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-839-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/839.lean` at 5f895c05f41b, theorem `erdos_839.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 839

*References:*
- [erdosproblems.com/839](https://www.erdosproblems.com/839)
- [Er78f] Erdős, P., *Problems in number theory and combinatorics*, Proc. Sixth Manitoba Conf. on
  Numerical Math. (1978), 35-58.
- [Er92c] Erdős, P., *Some of my favourite unsolved problems*, J. Combin. Theory Ser. A (1992).

See also [Erdős Problem 359](https://www.erdosproblems.com/359) and
[Erdős Problem 867](https://www.erdosproblems.com/867).
-/

section

open Filter Real Finset
open scoped ENNReal

namespace Erdos839

/-- A sequence $a : \mathbb{N} \to \mathbb{N}$ is "sum-of-consecutive-free" if no term equals
the sum of a contiguous block of earlier terms. That is, for all $i$,
$a_i \neq a_j + a_{j+1} + \cdots + a_k$ for any $j \leq k < i$. -/
def SumOfConsecutiveFree (a : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, ∀ j k : ℕ, j ≤ k → k < i →
    a i ≠ ∑ l ∈ Finset.Icc j k, a l

/--
Erdős Problem 839 (Part 2, stronger) [Er78f][Er92c]:

Let $1 \leq a_1 < a_2 < \cdots$ be a strictly increasing sequence of positive integers
such that no $a_i$ is the sum of consecutive $a_j$ for $j < i$.
Is it true that $\lim_{x \to \infty} \frac{1}{\log x} \sum_{a_n < x} \frac{1}{a_n} = 0$?

This is equivalent to asking whether the range $\{a_1,a_2,\ldots\}$ has logarithmic density zero
(see `Set.HasLogDensity`).
-/
theorem _root_.eureka_erdos_839_parts_ii :
    ∀ (a : ℕ → ℕ), (∀ n, 1 ≤ a n) → StrictMono a → SumOfConsecutiveFree a →
    Set.HasLogDensity (Set.range a) 0 := by
  sorry
