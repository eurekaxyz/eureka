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

/-! Eureka open problem `paper-gaifmanconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/GaifmanConjecture.lean` at 5f895c05f41b, theorem `gaifman_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Gaifman's Conjecture

*References:*
* Haim Gaifman, *Operations on relational structures, functors and classes. I*,
  Proceedings of the Tarski Symposium (Proc. Sympos. Pure Math., Vol. XXV),
  American Mathematical Society, 1974, pp. 21–39.
* Anand Pillay and Saharon Shelah, *Classification theory over a predicate, I*,
  Notre Dame J. Formal Logic 26(4), 1985, pp. 361–376.
* [Saharon Shelah and Alexander Usvyatsov, *Stable amalgamation over a predicate and the Gaifman
  property*](https://arxiv.org/abs/2507.12631), 2025 (Introduction and Section 2.1).
-/

section

namespace GaifmanConjecture

open scoped FirstOrder
open FirstOrder.Language

universe u v w

/-- The $P$-part $M^P$ of an $L$-structure $M$: the $L$-substructure on $\{x \in M \mid P(x)\}$. -/
def pPart {L : FirstOrder.Language.{u, v}} [L.IsRelational] (P : L.Relations 1)
    (M : Type w) [L.Structure M] : L.Substructure M where
  carrier := {x | Structure.RelMap P ![x]}
  fun_mem f := isEmptyElim f

/-- The theory $T^P$ of the $P$-part of models of $T$. -/
def theoryOfP {L : FirstOrder.Language.{u, v}} [L.IsRelational] (P : L.Relations 1)
    (T : L.Theory) : L.Theory :=
  ⋂ M : Theory.ModelType.{u, v, max u v} T, L.completeTheory (pPart P M)

/-- The negation of `eureka_paper_gaifmanconjecture`: settling the problem the other way. -/
theorem _root_.eureka_paper_gaifmanconjecture_false :
    ¬ (∀ {L : FirstOrder.Language.{u, v}} [L.IsRelational] (hL : Countable L.Symbols) (P : L.Relations 1) {T : L.Theory} (hT : T.IsComplete) (hP : ∀ M : Theory.ModelType.{u, v, max u v} T, Nonempty (pPart P M)) (hcat : ∀ (M N : Theory.ModelType.{u, v, w} T) (f : pPart P M ≃[L] pPart P N), ∃ g : M ≃[L] N, ∀ x : pPart P M, g x = f x), ∀ B : Theory.ModelType.{u, v, w} (theoryOfP P T),
      ∃ M : Theory.ModelType.{u, v, w} T, Nonempty (pPart P M ≃[L] B)) := by
  sorry
