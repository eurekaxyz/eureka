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

/-! Eureka open problem `erdos-597`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/597.lean` at 5f895c05f41b, theorem `erdos_597`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 597

*Reference:* [erdosproblems.com/597](https://www.erdosproblems.com/597)

*References:*
- [Er87] Erdős, P., *Some problems on finite and infinite graphs*. Logic and combinatorics
  (Arcata, Calif., 1985) (1987), 223-228.
-/

section

open Cardinal Ordinal
open scoped Cardinal Ordinal

namespace Erdos597

/--
The graph-target ordinal partition relation $\alpha \to (\beta, G)^2$: for every red/blue
colouring of the edges of the complete graph on $\alpha$, either there is a red clique of
order type $\beta$, or there is a blue copy of the graph $G$ (an injective map sending the
edges of $G$ to blue edges).

This generalises `OrdinalCardinalRamsey`, replacing the blue clique of cardinality $c$
(i.e. a blue copy of $K_c$) by a blue copy of an arbitrary graph $G$.

Will be moved to `FormalConjecturesForMathlib/SetTheory/Ordinal/PartitionRelation.lean`
once the shared home for ordinal partition relations lands (see PR #4195).
-/
def OrdinalGraphRamsey {W : Type*} (α β : Ordinal.{0}) (G : SimpleGraph W) : Prop :=
  ∀ red blue : SimpleGraph α.ToType, IsCompl red blue →
    (∃ s, red.IsClique s ∧ typeLT s = β) ∨
    (∃ f : W → α.ToType, Function.Injective f ∧
      ∀ a b, G.Adj a b → blue.Adj (f a) (f b))

/--
**Erdős Problem 597** [Er87]. Let $G$ be a graph on at most $\aleph_1$
vertices which contains no $K_4$ and no $K_{\aleph_0,\aleph_0}$ (the complete bipartite
graph with $\aleph_0$ vertices in each class). Is it true that
$$\omega_1^2 \to (\omega_1 \omega, G)^2?$$
-/
theorem _root_.eureka_erdos_597 :
    ∀ (W : Type) (G : SimpleGraph W), #W ≤ ℵ_ 1 → G.CliqueFree 4 →
      (¬ ∃ A B : Set W, Disjoint A B ∧ A.Infinite ∧ B.Infinite ∧
        ∀ a ∈ A, ∀ b ∈ B, G.Adj a b) →
      OrdinalGraphRamsey ((ω_ 1) ^ (2 : ℕ)) ((ω_ 1) * ω) G := by
  sorry
