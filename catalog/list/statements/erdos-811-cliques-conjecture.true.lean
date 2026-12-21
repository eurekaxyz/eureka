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

/-! Eureka open problem `erdos-811-cliques-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/811.lean` at 5f895c05f41b, theorem `erdos_811.variants.cliques_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 811

*References:*
- [erdosproblems.com/811](https://www.erdosproblems.com/811)
- [ErTu93] P. Erdős and Zs. Tuza, *Rainbow subgraphs in edge-colorings of complete graphs*,
  Ann. Discrete Math. 55 (1993), 81–88.
- [AxCl24] M. Axenovich and F. C. Clemen, *Rainbow subgraphs in edge-colored complete graphs:
  answering two questions by Erdős and Tuza*, J. Graph Theory (2024),
  [arXiv:2209.13867](https://arxiv.org/abs/2209.13867).
- [ClWa23] F. C. Clemen and A. Z. Wagner, *Balanced edge-colorings avoiding rainbow cliques of
  size four*, Electron. J. Combin. 30 (2023), P3.17,
  [arXiv:2303.15476](https://arxiv.org/abs/2303.15476).
-/

section

open Filter SimpleGraph

namespace Erdos811

/-- An edge colouring of $K_n$ with $m$ colours is balanced if every vertex is incident to exactly
$(n - 1)/m$ edges of each colour. For $m \ge 2$ and $n \equiv 1 \pmod m$ this is
$\lfloor n/m \rfloor$, as on the problem page. -/
def IsBalanced {n m : ℕ} (C : TopEdgeLabeling (Fin n) (Fin m)) : Prop :=
  ∀ (i : Fin m) (v : Fin n), ((C.labelGraph i).neighborSet v).ncard = (n - 1) / m

/-- `H` has the rainbow property if, with $m = e(H)$, for all large $n \equiv 1 \pmod m$ every
balanced $m$-colouring of $K_n$ contains a rainbow copy of `H`. -/
def HasRainbowProperty {α : Type*} [Fintype α] (H : SimpleGraph α) : Prop :=
  ∀ᶠ n in atTop, n ≡ 1 [MOD H.edgeSet.ncard] →
    ∀ C : TopEdgeLabeling (Fin n) (Fin H.edgeSet.ncard), IsBalanced C →
      ∃ f : H.Copy ⊤, IsRainbow f.toHom C

/-- Axenovich and Clemen [AxCl24] conjecture that no complete graph $K_q$ with $q \ge 4$ has the
rainbow property. -/
theorem _root_.eureka_erdos_811_cliques_conjecture (q : ℕ) (hq : 4 ≤ q) :
    ¬ HasRainbowProperty (⊤ : SimpleGraph (Fin q)) := by
  sorry
