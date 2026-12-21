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

/-! Eureka open problem `arxiv-2511-02892-strongcolouring-strong-colouring-cycles-four`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2511.02892/StrongColouring.lean` at 5f895c05f41b, theorem `strong_colouring_cycles_four`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Strong colouring for maximum degree 2

Let $G$ be a graph and let $H$ be a disjoint union of cliques $K_k$ on the same vertex set. The
graph $G$ is *strongly $k$-colourable* if $G \cup H$ is $k$-colourable for every such $H$.
We describe $H$ by a map `p` whose fibres are the cliques: two distinct vertices `u` and `v`
are adjacent in $H$ if and only if `p u = p v`.

*References:*
- P. Haxell, *Strong colouring for maximum degree 2*, Problem 3.1 in A. Onderko (ed.), *Open
  problems of the 33rd Workshop on Cycles and Colourings*,
  [arXiv:2511.02892](https://arxiv.org/abs/2511.02892) (2025).
- P. E. Haxell, *On the strong chromatic number*, Combinatorics, Probability and Computing 13 (6)
  (2004), 857–865.
-/

section

namespace Arxiv.«2511.02892»

open SimpleGraph

/-- The disjoint union of cliques whose vertex sets are the fibres of `p`. -/
def cliquesOf {V ι : Type*} (p : V → ι) : SimpleGraph V :=
  SimpleGraph.fromRel fun u v => p u = p v

/-- Let $G$ be a disjoint union of cycles and let $H$ be a disjoint union of copies of $K_4$.
Is $G \cup H$ $4$-colourable? ([Problem 3.1](https://arxiv.org/pdf/2511.02892#page=4))

The graphs share the finite vertex set `V`, and every vertex lies in one copy of $K_4$. The
cycles of $G$ need not cover `V`, so every vertex has degree $0$ or $2$ in $G$. -/
theorem _root_.eureka_arxiv_2511_02892_strongcolouring_strong_colouring_cycles_four :
    ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] (p : V → V),
      (∀ v, G.degree v = 0 ∨ G.degree v = 2) →
      (∀ v, {w | p w = p v}.ncard = 4) →
      (G ⊔ cliquesOf p).Colorable 4 := by
  sorry
