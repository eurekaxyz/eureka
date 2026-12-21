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

/-! Eureka open problem `erdos-963-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/963.lean` at 5f895c05f41b, theorem `erdos_963.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 963

*References:*
- [erdosproblems.com/963](https://www.erdosproblems.com/963)
- [Er65] Erdős, P., *Extremal problems in number theory*. Proc. Sympos. Pure Math., Vol. VIII
  (1965), 181-189. [PDF](https://www.renyi.hu/~p_erdos/1965-02.pdf)

A set `B` of real numbers is dissociated if all sums over its finite subsets are distinct. This is
`AddDissociated` in Mathlib.
-/

section

open Filter Asymptotics

namespace Erdos963

/-- $f(n)$ is the largest $k$ such that every set $A\subset\mathbb{R}$ with $n$ elements has a
dissociated subset with at least $k$ elements. The set of such $k$ contains $0$ (take the empty
subset) and is bounded by $n$, so `sSup` is a true maximum. The set $A$ may contain $0$, which
can never belong to a dissociated set. For $n = 0$ the value is $0$. -/
noncomputable def f (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∀ A : Finset ℝ, A.card = n →
    ∃ B ⊆ A, k ≤ B.card ∧ AddDissociated (B : Set ℝ)}

/--
Let $f(n)$ be the maximal $k$ such that in any set $A\subset \mathbb{R}$ of size $n$ there is a
subset $B\subseteq A$ of size $\lvert B\rvert\geq k$ which is dissociated that is, the sums
$\sum_{b\in S}b$ are distinct for all $S\subseteq B$. Estimate $f(n)$ - in particular, is it true
that $f(n)\geq \lfloor \log_2 n\rfloor$?

This is the second part. Erdős [Er65, p. 188] asks whether the bound $\lfloor\log_3 n\rfloor$ can
be improved to $\lfloor\log_2 n\rfloor$. We state it for all $n\geq 1$, with
$\lfloor\log_2 n\rfloor$ written as `Nat.log 2 n`.

As on the problem page, $A$ is any set of reals. [Er65] speaks of "given numbers" and uses the
example $a_i=i$. Allowing negative numbers makes the question harder. A dissociated set never
contains both $x$ and $-x$, and changing signs keeps a set dissociated. So the largest dissociated
subsets of $A$ and of $\{\lvert a\rvert : a\in A,\ a\neq 0\}$ have the same size, and the sets
$\{\pm a : a\in S\}$ (with $0$ added for odd $n$) show that $f(2m)=f(2m+1)$ is the least size of a
largest dissociated subset of a set of $m$ positive reals. Hence this statement asks for
$\lfloor\log_2 m\rfloor+1$ for $m$ positive reals. The question for positive reals with
$\lfloor\log_2\lvert A\rvert\rfloor$, one less, is `erdos_963.variants.positive`; it follows from
this statement.
-/
theorem _root_.eureka_erdos_963_parts_ii :
    ∀ n : ℕ, 1 ≤ n → Nat.log 2 n ≤ f n := by
  sorry
