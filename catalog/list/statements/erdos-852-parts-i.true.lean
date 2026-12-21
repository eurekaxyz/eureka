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

/-! Eureka open problem `erdos-852-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/852.lean` at 5f895c05f41b, theorem `erdos_852.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 852

*References:*
- [erdosproblems.com/852](https://www.erdosproblems.com/852)
- [Er85c] Erdős, P., *On some of my problems in number theory I would most like to see solved*.
  Number theory (Ootacamund, 1984) (1985), 74-84.
- [A001223](https://oeis.org/A001223)
- [A053597](https://oeis.org/A053597)
- [A078515](https://oeis.org/A078515)
-/

section

open Filter

namespace Erdos852

/-- The $H$ prime gaps $d_n, d_{n+1}, \ldots, d_{n+H-1}$ are pairwise distinct.

Here $d_n = p_{n+1} - p_n$ is `primeGap n`, so the primes are indexed from $p_0 = 2$. The empty run
$H = 0$ and every run with $H = 1$ are distinct. -/
def DistinctGapRun (n H : ℕ) : Prop :=
  Set.InjOn primeGap (Set.Ico n (n + H))

/--
Let $d_n = p_{n+1} - p_n$, where $p_n$ is the $n$th prime. Let $h(x)$ be maximal such that for
some $n < x$ the numbers $d_n, d_{n+1}, \ldots, d_{n+h(x)-1}$ are all distinct [Er85c]. Estimate
$h(x)$. In particular, is it true that
$$h(x) > (\log x)^c$$
for some constant $c > 0$?

The statement avoids defining $h$. Since $h(x)$ is the longest such run, $h(x) > y$ holds exactly
when some $n < x$ starts a run of $H > y$ distinct gaps. We state the question this way, with $x$
real. We read it as asking for one $c > 0$ such that the inequality holds for all large $x$.

The primes are indexed from $p_0 = 2$, as in `primeGap`. Shifting the index by one does not change
the question.
-/
theorem _root_.eureka_erdos_852_parts_i :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ x : ℝ in atTop,
      ∃ n : ℕ, (n : ℝ) < x ∧ ∃ H : ℕ, (Real.log x) ^ c < (H : ℝ) ∧ DistinctGapRun n H := by
  sorry
