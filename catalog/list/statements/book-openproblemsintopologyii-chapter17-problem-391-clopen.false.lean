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

/-! Eureka open problem `book-openproblemsintopologyii-chapter17-problem-391-clopen`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter17.lean` at 5f895c05f41b, theorem `problem_391_clopen`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Selection problems for hyperspaces

*Reference:* V. Gutev and T. Nogura, *Selection problems for hyperspaces*, in
E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 17, pp. 161–170.

Throughout the chapter, spaces are infinite and Hausdorff. Selections are continuous
in the relative Vietoris topology. The chapter calls a space totally disconnected
if every singleton is an intersection of clopen sets (p. 167). This is
`TotallySeparatedSpace` in Mathlib.

* [HM09] M. Hrušák and I. Martínez-Ruiz, *Selections and weak orderability*,
  Fund. Math. 203 (2009), 1–20.
* [HM10] M. Hrušák and I. Martínez-Ruiz, *Spaces determined by selections*,
  Topology Appl. 157 (2010), 1448–1453.
* [G14] V. Gutev, *Selections and hyperspaces*, in *Recent Progress in General
  Topology III*, Springer, 2014, pp. 535–579.
* [G25] V. Gutev, *Extension of hyperspace selections*, https://arxiv.org/abs/2310.19085
* [G26] V. Gutev, *On the variety of hyperspace selections*, https://arxiv.org/abs/2606.01431
-/

section

namespace OpenProblemsInTopologyII.Chapter17

open TopologicalSpace Set

/-- A continuous selection on $D$. The values of $f$ outside $D$ are immaterial.
Any map from $D$ to a nonempty $X$ extends to a function on all subsets of $X$. -/
def IsSelection {X : Type*} [TopologicalSpace X] (D : Set (Set X)) (f : Set X → X) : Prop :=
  letI := TopologicalSpace.vietoris X
  ContinuousOn f D ∧ ∀ s ∈ D, f s ∈ s

/-- The family $D$ admits a continuous selection. -/
def HasSelection {X : Type*} [TopologicalSpace X] (D : Set (Set X)) : Prop :=
  ∃ f, IsSelection D f

/-- The family $\mathcal F_n(X)$ of nonempty sets with at most $n$ points.
All such sets are closed in a Hausdorff space. -/
def finiteFamily (X : Type*) (n : ℕ) : Set (Set X) :=
  {s | s.Nonempty ∧ s.encard ≤ n}

/-- The hyperspace $\mathcal F(X)$ of nonempty closed subsets of $X$. -/
def closedFamily (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {s | s.Nonempty ∧ IsClosed s}

/-- By [G26, Theorem 2.4], a Sorgenfrey well-ordering is a weak ordering for which
every nonempty set closed in the original topology has a least element. -/
def SorgenfreyWellOrderable (X : Type*) [t : TopologicalSpace X] : Prop :=
  ∃ _ : LinearOrder X, t ≤ Preorder.topology X ∧ ∀ s ∈ closedFamily X, ∃ x, IsLeast s x

/-- Points obtained by evaluating a continuous selection on the whole space. -/
def selectionValues (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∃ f, IsSelection (closedFamily X) f ∧ f univ = x}

/-- The negation of `eureka_book_openproblemsintopologyii_chapter17_problem_391_clopen`: settling the problem the other way. -/
theorem _root_.eureka_book_openproblemsintopologyii_chapter17_problem_391_clopen_false :
    ¬ (∀ (X : Type) (_ : TopologicalSpace X), Infinite X → T2Space X → TotallySeparatedSpace X →
      HasSelection (closedFamily X) → ∀ U : Set X, IsOpen U → U.Nonempty →
        ∃ V ⊆ U, IsClopen V ∧ V.Nonempty) := by
  sorry
