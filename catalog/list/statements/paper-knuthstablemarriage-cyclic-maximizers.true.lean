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

/-! Eureka open problem `paper-knuthstablemarriage-cyclic-maximizers`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/KnuthStableMarriage.lean` at 5f895c05f41b, theorem `cyclic_maximizers`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Knuth's extremal conjectures for stable marriage

*Reference:* D. E. Knuth,
[An Exact Analysis of Stable Allocation](https://doi.org/10.1006/jagm.1996.0020),
*Journal of Algorithms* 20 (1996), 431–442, Section 6, p. 441.
The [preprint](https://arxiv.org/pdf/math/9503235#page=8) has the conjectures in Section 6.

Men have independent uniformly random complete strict rankings. Women's rankings are fixed.
The expected proposal count equals the expected sum of men's one-based assigned ranks.
-/

section

namespace KnuthStableMarriage

/-- A fixed profile of women's rankings of men. -/
abbrev Priorities (n : ℕ) := Fin n → Equiv.Perm (Fin n)

/-- Expected number of proposals, averaging over the independent uniform rankings of all men. -/
noncomputable def expectedProposals {n : ℕ} (Q : Priorities n) : ℝ :=
  (∑ P : Priorities n, (StableMarriage.numProposals ⟨P, Q⟩ : ℝ)) /
    Fintype.card (Priorities n)

/-- Woman $j$ ranks men in the order $j,j+1,\ldots,j+n-1$ modulo $n$. -/
def cyclicPriorities (n : ℕ) : Priorities n :=
  fun j ↦ (finCycle j).symm

/-- A profile is cyclic if relabeling both sides gives the cyclic preference lists. -/
def IsCyclic {n : ℕ} (Q : Priorities n) : Prop :=
  ∃ men women : Equiv.Perm (Fin n), ∀ j k, Q (women j) (men (finCycle j k)) = k

/--
The uniqueness part of Knuth's cyclic-maximizer conjecture, restricted to $n \ge 3$.
For $n=2$, every priority profile has the same expected proposal count, including noncyclic ones.
-/
theorem _root_.eureka_paper_knuthstablemarriage_cyclic_maximizers (n : ℕ) (hn : 3 ≤ n) (Q : Priorities n) :
    (∀ R : Priorities n, expectedProposals R ≤ expectedProposals Q) ↔ IsCyclic Q := by
  sorry
