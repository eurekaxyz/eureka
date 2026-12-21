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

/-! Eureka open problem `book-openproblemsintopologyii-chapter15-problem-359-separable`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter15.lean` at 5f895c05f41b, theorem `problem_359_separable`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Stratifiable spaces and the $M_1$ problem

*References:*
- G. Gruenhage, [Are stratifiable spaces $M_1$?](https://doi.org/10.1016/B978-044452208-5/50015-6),
  in E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 15, pp. 143–150.
- K. Tamano, [A base, a quasi-base, and a monotone normality operator for $C_k(P)$](
  https://topology.nipissingu.ca/tp/reprints/v32/tp32023.pdf), Topology Proc. 32 (2008),
  277–290, Theorem 1.
- E. Reznichenko, [Stratifiability of $C_k(X)$ for a class of separable metrizable $X$](
  https://doi.org/10.1016/j.topol.2007.04.030), Topology Appl. 155 (2008), 2060–2062.

We use the book's marginal numbers. The function spaces have the compact-open topology.
-/

section

namespace OpenProblemsInTopologyII.Chapter15

open Topology TopologicalSpace Set

/-- Borges's stratification by open sets, monotone in the closed set and decreasing in $n$. -/
def Stratifiable (X : Type) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ U : Set X → ℕ → Set X,
    (∀ H, IsClosed H → (∀ n, IsOpen (U H n)) ∧ Antitone (U H) ∧
      H = (⋂ n, U H n) ∧ H = (⋂ n, closure (U H n))) ∧
    ∀ H K, IsClosed H → IsClosed K → H ⊆ K → ∀ n, U H n ⊆ U K n

/-- A basis split into countably many closure-preserving families, all of whose
members satisfy the extra condition $P$. -/
def HasCPBasis (X : Type) [TopologicalSpace X] (P : Set X → Prop) : Prop :=
  ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    (∀ n, ∀ F ⊆ B n, closure (⋃₀ F) = ⋃ U ∈ F, closure U) ∧
    ∀ n, ∀ U ∈ B n, P U

/-- A regular space with a $\sigma$-closure-preserving basis. -/
def IsM1 (X : Type) [TopologicalSpace X] : Prop :=
  T3Space X ∧ HasCPBasis X (fun _ ↦ True)

/-- An $M_0$-space has a $\sigma$-closure-preserving basis of clopen sets. -/
def IsM0 (X : Type) [TopologicalSpace X] : Prop :=
  T3Space X ∧ HasCPBasis X IsClopen

/-- Nagami's $\mu$-spaces embed in countable products of paracompact Hausdorff spaces
that are countable unions of closed metrizable subspaces. -/
def IsMuSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : ℕ → Type) (_ : ∀ n, TopologicalSpace (Y n)),
    (∀ n, T2Space (Y n) ∧ ParacompactSpace (Y n) ∧
      ∃ F : ℕ → Set (Y n), (⋃ k, F k) = univ ∧ ∀ k, IsClosed (F k) ∧ MetrizableSpace (F k)) ∧
    ∃ f : X → ∀ n, Y n, IsEmbedding f

/-- $\operatorname{Ind} X < n$ for the large inductive dimension. The shift by one
keeps the empty space at dimension $-1$ in the recursion. -/
def indLT : ℕ → (X : Type) → [TopologicalSpace X] → Prop
  | 0, X, _ => IsEmpty X
  | n + 1, X, _ => ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U ∧ indLT n (frontier V)

/-- The negation of `eureka_book_openproblemsintopologyii_chapter15_problem_359_separable`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter15_problem_359_separable_false :
    ¬ (∀ (X : Type) (_ : TopologicalSpace X), SeparableSpace X → Stratifiable X → ∀ n : ℕ,
      (HasLebesgueCoveringDimensionLE X n ↔ indLT (n + 1) X)) := by
  sorry
