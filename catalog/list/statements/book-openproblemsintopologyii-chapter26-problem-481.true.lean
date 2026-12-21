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

/-! Eureka open problem `book-openproblemsintopologyii-chapter26-problem-481`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Books/OpenProblemsInTopologyII/Chapter26.lean` at 5f895c05f41b, theorem `problem_481`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Linearly Lindelöf problems

*Reference:* Elliott Pearl, *Linearly Lindelöf problems*, in E. Pearl (ed.),
*Open Problems in Topology II*, Elsevier, 2007, Chapter 26, pp. 225–231.

Regular and normal spaces here are $T_1$, and locally compact spaces are Hausdorff.
We take the spaces in Pavlov's Questions 11–13 to be Tychonoff, the factors in
Question 17 to be regular as in Moore's Michael space construction, and the space in
Question 18 to be Hausdorff. Pearl does not specify separation axioms in these questions.
Questions asking for a ZFC result are stated without additional set-theoretic hypotheses.
-/

section

namespace OpenProblemsInTopologyII.Chapter26

open TopologicalSpace Topology Set
open scoped Cardinal Ordinal

/-- Every increasing open cover indexed by a cardinal has a countable subcover. -/
def LinearlyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (κ : Cardinal.{0}) (U : κ.ord.ToType → Set X), Monotone U → (∀ i, IsOpen (U i)) →
    (⋃ i, U i) = univ → ∃ s : Set κ.ord.ToType, s.Countable ∧ (⋃ i ∈ s, U i) = univ

/-- The least cardinality of a topological basis, with the usual lower bound $\aleph_0$. -/
noncomputable def weight (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  (⨅ B : {B : Set (Set X) // IsTopologicalBasis B}, #B.1) + ℵ₀

/--
A set $B$ converges to $x$ if every open neighbourhood of $x$ omits strictly fewer
than $|B|$ points of $B$.
-/
def ConvergesTo {X : Type} [TopologicalSpace X] (B : Set X) (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U → #(B \ U : Set X) < #B

/--
Each subset of uncountable regular cardinality at most the weight of the space has a
subset of the same cardinality converging to a point of the space.
-/
def SequentiallyLinearlyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ℵ₀ < #A → Cardinal.IsRegular (#A) → #A ≤ weight X →
    ∃ B ⊆ A, #B = #A ∧ ∃ x : X, ConvergesTo B x

/-- Every discrete subspace has Lindelöf closure in the ambient space. -/
def DiscretelyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, DiscreteTopology D → IsLindelof (closure D)

/-- Every open cover of cardinality $\aleph_1$ has a countable subcover. -/
def OmegaOneLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : Set (Set X), #U = ℵ₁ → (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ V ⊆ U, V.Countable ∧ ⋃₀ V = univ

/--
The Hušek number is at most $\aleph_1$ if no subset of uncountable regular cardinality
converges to a point outside it.
-/
def HusekLEAlephOne (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (A : Set X), x ∉ A → ℵ₁ ≤ #A → Cardinal.IsRegular (#A) → ¬ ConvergesTo A x

/-- A realcompact space embeds as a closed subspace of a product of real lines. -/
def Realcompact (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type) (f : X → ι → ℝ), IsClosedEmbedding f

/--
A basis has countable order if every strictly decreasing sequence of its members is
a neighbourhood basis at each point in the intersection.
-/
def HasBaseOfCountableOrder (X : Type) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ U : ℕ → Set X, (∀ n, U n ∈ B) → StrictAnti U →
      ∀ x : X, (∀ n, x ∈ U n) → ∀ V : Set X, IsOpen V → x ∈ V → ∃ n, U n ⊆ V

/--
Question 15 (481). Is there a nonmetrizable linearly Lindelöf space with a base of
countable order? The original paper of Arhangel'skiĭ and Buzyakova (reference [4]
of the chapter) assumes Tychonoff spaces.
-/
theorem _root_.eureka_book_openproblemsintopologyii_chapter26_problem_481 :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ LinearlyLindelof X ∧
      HasBaseOfCountableOrder X ∧ ¬ MetrizableSpace X := by
  sorry
