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

/-! Eureka open problem `erdos-1155-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1155.lean` at 5f895c05f41b, theorem `erdos_1155.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 1155

*Reference:* [erdosproblems.com/1155](https://www.erdosproblems.com/1155)

Construct a random graph on $n$ vertices in the following way: begin with the complete graph
$K_n$. At each stage, choose uniformly a random triangle in the graph and delete all the edges
of this triangle. Repeat until the graph is triangle-free. If $f(n)$ is the number of edges
remaining, is it true that $\mathbb{E}[f(n)] \asymp n^{3/2}$ and that $f(n) \ll n^{3/2}$
almost surely?

A problem of Bollobás and Erdős [Bo98, p.231][Va99, 3.61].

Bohman, Frieze, and Lubetzky [BFL15] proved that $f(n) = n^{3/2 + o(1)}$ a.s.

[Bo98] Bollobás, B., *To prove and conjecture: Paul Erdős and his mathematics*.
Amer. Math. Monthly (1998), 209–237.

[Va99] Various, *Some of Paul’s favorite problems*. Conference booklet (1999), Problem 3.61.

[Gr97] Grable, D. A., _On random greedy triangle packing_, Electronic Journal of
Combinatorics 4 (1997), Research Paper 11.

[BFL15] Bohman, T., Frieze, A., and Lubetzky, E., _Random triangle removal_,
Advances in Mathematics 280 (2015), 379--438.
-/

section

open SimpleGraph Filter

open scoped Topology

namespace Erdos1155

open scoped Classical in
/-- Expected terminal payoff for uniform triangle removal from `G`, with at most `fuel`
steps. At each step all three edges of a uniformly chosen triangle are removed. -/
noncomputable def triangleRemovalAverage {n : ℕ} (payoff : ℕ → ℝ) :
    ℕ → SimpleGraph (Fin n) → ℝ
  | 0, G => payoff G.edgeFinset.card
  | fuel + 1, G =>
    let triangles := G.cliqueFinset 3
    if triangles.Nonempty then
      (∑ t ∈ triangles, triangleRemovalAverage payoff fuel
        (G.deleteEdges (t.offDiag.image Sym2.mk.uncurry))) / triangles.card
    else payoff G.edgeFinset.card

/-- The probability of a terminal edge-count event. The initial edge count bounds the
number of removal steps, so this fuel runs the process until it is triangle-free. -/
noncomputable def triangleRemovalEdgeProb (n : ℕ) (P : ℕ → Prop) : ℝ :=
  open scoped Classical in
  triangleRemovalAverage (n := n) (fun k ↦ if P k then 1 else 0) (n.choose 2) ⊤

/-- The expected number of edges remaining after triangle removal from $K_n$. -/
noncomputable def triangleRemovalExpectedEdges (n : ℕ) : ℝ :=
  triangleRemovalAverage (n := n) (fun k ↦ k) (n.choose 2) ⊤

/--
Erdős Problem #1155, Part 1 [Bo98, p.231]:

$\mathbb{E}[f(n)] \asymp n^{3/2}$, i.e., there exist constants $c_1, c_2 > 0$ such that for all
sufficiently large $n$, $c_1 \cdot n^{3/2} \leq \mathbb{E}[f(n)] \leq c_2 \cdot n^{3/2}$.
-/
theorem _root_.eureka_erdos_1155_parts_i :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
      ∃ N₀ : ℕ, ∀ n : ℕ, n ≥ N₀ →
        c₁ * (n : ℝ) ^ ((3 : ℝ) / 2) ≤ triangleRemovalExpectedEdges n ∧
        triangleRemovalExpectedEdges n ≤ c₂ * (n : ℝ) ^ ((3 : ℝ) / 2) := by
  sorry
