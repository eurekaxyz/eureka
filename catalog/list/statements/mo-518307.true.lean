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

/-! Eureka open problem `mo-518307`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Mathoverflow/518307.lean` at 5f895c05f41b, theorem `trinomialClosure_is_real_algebraic`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Is the trinomial closure of the real solvable numbers real closed?

Let $L$ be the field of real algebraic numbers whose Galois closure over $\mathbb{Q}$ has
solvable Galois group. Let $M$ be the smallest subfield of $\mathbb{R}$ containing $L$ and
closed under real roots of trinomials $x^n + ax + b$ with $n \ge 2$ and $a, b \in M$.
The question asks whether $M$ is the field of all real algebraic numbers.

*Reference:* [MathOverflow 518307](https://mathoverflow.net/questions/518307), asked by
[Jayyswan](https://mathoverflow.net/users/604359/jayyswan).
-/

section

namespace Mathoverflow518307

/-- The set of real algebraic numbers whose Galois closure over `ℚ` has solvable Galois
group.

The algebraicity condition is necessary: the minimal polynomial of a transcendental number is
`0`, whose Galois group is trivial and hence solvable. -/
def realSolvable : Set ℝ :=
  {x | IsAlgebraic ℚ x ∧ Group.IsSolvable (minpoly ℚ x).Gal}

/-- A subfield `F` of `ℝ` is closed under real roots of trinomials `x ^ n + a * x + b` with
`n ≥ 2` and `a, b ∈ F`. -/
def IsTrinomialClosed (F : Subfield ℝ) : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ a ∈ F, ∀ b ∈ F, ∀ τ : ℝ, τ ^ n + a * τ + b = 0 → τ ∈ F

/-- The smallest subfield of `ℝ` containing `realSolvable` and closed under real roots of
trinomials. -/
noncomputable def trinomialClosure : Subfield ℝ :=
  sInf {F : Subfield ℝ | realSolvable ⊆ F ∧ IsTrinomialClosed F}

/-- The trinomial closure of the real solvable numbers is the field of all real algebraic
numbers. -/
theorem _root_.eureka_mo_518307 :
    ∀ x : ℝ, x ∈ trinomialClosure ↔ IsAlgebraic ℚ x := by
  sorry
