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

/-! Eureka open problem `paper-disjointnppairs-no-complete-disjoint-np-pair`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/DisjointNPPairs.lean` at 5f895c05f41b, theorem `no_complete_disjoint_NP_pair`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Complete disjoint NP pairs

*References:*
* [Ra94] Razborov, A. A. (1994). "On provably disjoint NP-pairs." *BRICS Report Series*
  RS-94-36; ECCC TR94-006.
* [KMT03] Köbler, J., Messner, J., and Torán, J. (2003). "Optimal proof systems imply complete
  sets for promise classes." *Inform. and Comput.* 184, pp. 71--92.
* [GSSZ04] Glaßer, C., Selman, A. L., Sengupta, S., and Zhang, L. (2004). "Disjoint NP-pairs."
  *SIAM J. Comput.* 33, pp. 1369--1416.
* [Pu17] Pudlák, P. (2017). "Incompleteness in the finite domain." *Bull. Symbolic Logic* 23,
  pp. 405--441. [arXiv:1601.01487](https://arxiv.org/abs/1601.01487)
* [Kh22] Khaniki, E. (2022). "New relations and separations of conjectures about incompleteness
  in the finite domain." *J. Symbolic Logic* 87, pp. 912--937.
  [arXiv:1904.01362](https://arxiv.org/abs/1904.01362)
-/

section

namespace DisjointNPPairs

open ComplexityTheory

/-- A **disjoint NP pair**: two languages in `NP` with no common element. -/
structure IsDisjointNPPair (A B : DecisionProblem) : Prop where
  memA : A ∈ NP
  memB : B ∈ NP
  disjoint : ∀ x, ¬(A x = true ∧ B x = true)

/-- A **disjoint coNP pair**: two languages in `coNP` with no common element. -/
structure IsDisjointCoNPPair (A B : DecisionProblem) : Prop where
  memA : A ∈ coNP
  memB : B ∈ coNP
  disjoint : ∀ x, ¬(A x = true ∧ B x = true)

/-- The pair `(A, B)` **reduces** to the pair `(A', B')`: a polynomial-time map sends `A` into
`A'` and `B` into `B'` (a many-one reduction of pairs, [GSSZ04, Theorem 2.14]). -/
def PairReducible (A B A' B' : DecisionProblem) : Prop :=
  ∃ f : List Bool → List Bool, IsPolyTime f ∧
    (∀ x, A x = true → A' (f x) = true) ∧ (∀ x, B x = true → B' (f x) = true)

/-- `(A, B)` is a **complete disjoint NP pair**: a disjoint NP pair to which every disjoint NP
pair reduces. -/
def IsCompleteNPPair (A B : DecisionProblem) : Prop :=
  IsDisjointNPPair A B ∧ ∀ A' B', IsDisjointNPPair A' B' → PairReducible A' B' A B

/-- `(A, B)` is a **complete disjoint coNP pair**. -/
def IsCompleteCoNPPair (A B : DecisionProblem) : Prop :=
  IsDisjointCoNPPair A B ∧ ∀ A' B', IsDisjointCoNPPair A' B' → PairReducible A' B' A B

/-- A pair `(A, B)` is **P-separable** if some language in `P` contains `A` and misses `B`. -/
def IsPSeparable (A B : DecisionProblem) : Prop :=
  ∃ S ∈ P, (∀ x, A x = true → S x = true) ∧ ∀ x, B x = true → S x = false

/-- A P-separable pair is disjoint. -/
lemma IsPSeparable.disjoint {A B : DecisionProblem} (h : IsPSeparable A B) (x : List Bool) :
    ¬(A x = true ∧ B x = true) := by
  obtain ⟨S, -, hA, hB⟩ := h
  rintro ⟨ha, hb⟩
  have h1 := hA x ha
  have h2 := hB x hb
  rw [h1] at h2
  cases h2

/--
**There is no complete disjoint NP pair** (Razborov [Ra94]; Pudlák's conjecture `DisjNP` [Pu17]).

No disjoint NP pair is complete under polynomial-time many-one reductions of pairs. This is the
strongest of the "incompleteness in the finite domain" conjectures: it implies that no
length-optimal propositional proof system exists [Ra94, KMT03], hence `NP ≠ coNP` and `P ≠ NP`.
Equivalently [Pu17], for every consistent polynomial-time axiomatized theory `T ⊇ S¹₂` some
disjoint NP pair is not provably disjoint in `T`.
-/
theorem _root_.eureka_paper_disjointnppairs_no_complete_disjoint_np_pair :
    ¬∃ A B : DecisionProblem, IsCompleteNPPair A B := by
  sorry
