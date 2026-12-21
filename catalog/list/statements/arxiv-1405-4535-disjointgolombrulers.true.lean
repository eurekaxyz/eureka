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

/-! Eureka open problem `arxiv-1405-4535-disjointgolombrulers`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1405.4535/DisjointGolombRulers.lean` at 5f895c05f41b, theorem `disjoint_golomb_rulers`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Disjoint Golomb rulers

A family of disjoint Golomb rulers consists of pairwise disjoint sets of marks, each with
unique positive differences. Let $H(I,J)$ be the least positive interval size that contains
$I$ disjoint rulers with $J$ marks each. The disjoint-ruler conjecture says that every set of
$H(I,J)$ positive integers contains such a family.

*References:*
* B. Xiu, C. Fan and M. Liang,
  [On Disjoint Golomb Rulers](https://arxiv.org/abs/1405.4535), Conjecture 1.
* X. Xu, B. Xiu, C. Fan and M. Liang,
  [Some constructive results on Disjoint Golomb Rulers](https://arxiv.org/abs/2409.14409),
  Conjecture 1.
-/

section

namespace Arxiv.«1405.4535»

/-- A family of $I$ disjoint $J$-mark Golomb rulers contained in the finite set $A$. -/
def IsDGRFamily (I J : ℕ) (A : Finset ℕ) (R : Finset (Finset ℕ)) : Prop :=
  R.card = I ∧
    (∀ r ∈ R, r ⊆ A ∧ r.card = J ∧ IsSidon (r : Set ℕ)) ∧
    ∀ r ∈ R, ∀ s ∈ R, r ≠ s → Disjoint r s

instance (I J : ℕ) (A : Finset ℕ) (R : Finset (Finset ℕ)) :
    Decidable (IsDGRFamily I J A R) := by
  unfold IsDGRFamily
  infer_instance

/-- The set $A$ contains $I$ disjoint $J$-mark Golomb rulers. -/
def HasDGRIn (I J : ℕ) (A : Finset ℕ) : Prop :=
  ∃ R : Finset (Finset ℕ), IsDGRFamily I J A R

/-- The interval $\{1,\ldots,N\}$ is the smallest positive interval admitting the family. -/
def IsLeastDGRScope (I J N : ℕ) : Prop :=
  0 < N ∧ HasDGRIn I J (Finset.Icc 1 N) ∧
    ∀ M : ℕ, 0 < M → M < N → ¬ HasDGRIn I J (Finset.Icc 1 M)

/--
For positive $I$ and $J$, every set of $H(I,J)$ positive integers contains $I$ disjoint
$J$-mark Golomb rulers. Here the minimum defining $H(I,J)$ is stated explicitly.
-/
theorem _root_.eureka_arxiv_1405_4535_disjointgolombrulers :
    ∀ I J : ℕ, 0 < I → 0 < J →
      ∃ N : ℕ, IsLeastDGRScope I J N ∧
        ∀ A : Finset ℕ, (∀ a ∈ A, 0 < a) → A.card = N → HasDGRIn I J A := by
  sorry
