/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-168-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/168.lean` at 5f895c05f41b, theorem `erdos_168.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 168

*Reference:* [erdosproblems.com/168](https://www.erdosproblems.com/168)

* [GSW77] Graham, R. L., Spencer, J. H. and Witsenhausen, H. S., On extremal density
  theorems for linear forms (1977).
* [LLY26] Li, J., Li, S. and Yang, X., An exact formula for the density of sets without
  $\{n,2n,3n\}$, [arXiv:2612.11149](https://arxiv.org/abs/2612.11149) (2026).
-/

section

open scoped Topology

namespace Erdos168

/-- Say a finite set of natural numbers is *non ternary* if it contains no
3-term arithmetic progression of the form `n, 2n, 3n`. -/
def NonTernary (S : Finset ℕ) : Prop := ∀ n : ℕ, n ∉ S ∨ 2*n ∉ S ∨ 3*n ∉ S

/--`IntervalNonTernarySets N` is the (fin)set of non ternary subsets of `{1,...,N}`.
The advantage of defining it as below is that some proofs (e.g. that of `F 3 = 2`) become `rfl`. -/
def IntervalNonTernarySets (N : ℕ) : Finset (Finset ℕ) :=
  (Finset.Icc 1 N).powerset.filter
    fun S => ∀ n ∈ Finset.Icc 1 (N / 3 : ℕ), n ∉ S ∨ 2*n ∉ S ∨ 3*n ∉ S

/--`F N` is the size of the largest non ternary subset of `{1,...,N}`. -/
abbrev F (N : ℕ) : ℕ := (IntervalNonTernarySets N).sup Finset.card

/-- The negation of `eureka_erdos_168_parts_ii`: settling the problem the other way. -/
theorem _root_.eureka_erdos_168_parts_ii_false :
    ¬ (Irrational (Filter.atTop.limsup (fun N => (F N / N : ℝ)))) := by
  sorry
