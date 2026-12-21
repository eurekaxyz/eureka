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

/-! Eureka open problem `erdos-342-parts-iii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/342.lean` at 5f895c05f41b, theorem `erdos_342.parts.iii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 342

*References:*
- [erdosproblems.com/342](https://www.erdosproblems.com/342)
- [Ben Green's Open Problem 7](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.7)
- [OEIS A002858](https://oeis.org/A002858)
- [Gu04] Guy, Richard K., *Unsolved problems in number theory* (2004), xviii+437.
-/

section

open Nat Set Filter
open scoped Topology

namespace Erdos342

/-- `UniqueUlamSum a n m` means that $m$ has a unique representation as $a(i) + a(j)$
with $i < j < n$. -/
def UniqueUlamSum (a : ℕ → ℕ) (n m : ℕ) : Prop :=
  ∃! p : ℕ × ℕ, p.1 < p.2 ∧ p.2 < n ∧ m = a p.1 + a p.2

/-- `IsUlamSequence a` means that $a$ is the Ulam sequence (OEIS A002858):
$a(0) = 1$, $a(1) = 2$, and for each $n \geq 2$, $a(n)$ is the least integer
greater than $a(n-1)$ that has a unique representation as $a(i) + a(j)$
with $i < j < n$. -/
def IsUlamSequence (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ a 1 = 2 ∧
  ∀ n, 2 ≤ n →
    a (n - 1) < a n ∧
    UniqueUlamSum a n (a n) ∧
    ∀ m, a (n - 1) < m → m < a n → ¬ UniqueUlamSum a n m

/-- The negation of `eureka_erdos_342_parts_iii`: settling the problem the other way. -/
theorem _root_.eureka_erdos_342_parts_iii_false :
    ¬ (∀ a : ℕ → ℕ, IsUlamSequence a →
      Set.upperDensity (Set.range a) = 0) := by
  sorry
