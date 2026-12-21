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

/-! Eureka open problem `wiki-discretelogarithm`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/DiscreteLogarithm.lean` at 5f895c05f41b, theorem `isPolyTime_discreteLogDecision`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Polynomial-time computability of the discrete logarithm

This file formalizes the open problem of whether the discrete logarithm problem
in the multiplicative group of integers modulo a prime can be computed in
polynomial time on a deterministic classical Turing machine.

*References:*
- [Wikipedia: Discrete logarithm](https://en.wikipedia.org/wiki/Discrete_logarithm)
- [Wikipedia: List of unsolved problems in computer science](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_computer_science)
-/

section

namespace PolyTime

open ComplexityTheory

open scoped Classical in
/--
The decision version of the discrete logarithm problem in $(\mathbb{Z}/p\mathbb{Z})^\times$:
Given $(g, h, p, k)$, where $p$ is prime and $g, h$ are nonzero residues modulo $p$,
does there exist $x \le k$ such that $g^x \equiv h \pmod{p}$?

For inputs outside the intended group domain ($p$ not prime or $g, h$ not in $(0, p)$),
the decision problem evaluates to `false`.
-/
noncomputable def discreteLogDecision (input : ℕ × ℕ × ℕ × ℕ) : Bool :=
  let (g, h, p, k) := input
  if Nat.Prime p ∧ 0 < g ∧ g < p ∧ 0 < h ∧ h < p ∧ ∃ x ≤ k, (g ^ x) % p = h then
    true
  else
    false

/--
**The discrete logarithm problem**: Can the discrete logarithm decision problem in
$(\mathbb{Z}/p\mathbb{Z})^\times$ be solved in polynomial time on a deterministic classical computer?

*References:*
- [Wikipedia: List of unsolved problems in computer science](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_computer_science#Polynomial_versus_nondeterministic-polynomial_time_for_specific_algorithmic_problems)
- [Wikipedia: Discrete logarithm](https://en.wikipedia.org/wiki/Discrete_logarithm)
-/
theorem _root_.eureka_wiki_discretelogarithm :
    IsPolyTime discreteLogDecision := by
  sorry
