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

/-! Eureka open problem `erdos-1182`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1182.lean` at 5f895c05f41b, theorem `erdos_1182.variants.brandt_expects`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1182

*References:*
- [erdosproblems.com/1182](https://www.erdosproblems.com/1182)
- [Er78] Erdős, P., *Problems and results in combinatorial analysis and combinatorial number
  theory*. Proceedings of the Ninth Southeastern Conference on Combinatorics, Graph Theory, and
  Computing (Florida Atlantic Univ., Boca Raton, Fla., 1978) (1978), 29-40.
  [PDF](https://www.renyi.hu/~p_erdos/1978-36.pdf)
- [BEFRS80] Burr, S. A., Erdős, P., Faudree, R. J., Rousseau, C. C. and Schelp, R. H., *An extremal
  problem in generalized Ramsey theory*. Ars Combin. 10 (1980), 193-203.
  [PDF](https://www.renyi.hu/~p_erdos/1980-04.pdf)
- [Br96] Brandt, S., *Expanding graphs and Ramsey numbers*. Freie Universität Berlin, preprint
  A 96-24 (1996).
- [BBH98] Brandt, S., Brinkmann, G. and Harmuth, T., *All Ramsey numbers $r(K_3,G)$ for connected
  graphs of order 9*. Electron. J. Combin. 5 (1998), #R7.
- [Ch77] Chvátal, V., *Tree-complete graph Ramsey numbers*. J. Graph Theory 1 (1977), 93.
- [NiRo09] Nikiforov, V. and Rousseau, C. C., *Ramsey goodness and beyond*. Combinatorica 29
  (2009), 227-262.
- [Su07] Sudakov, B., *Ramsey numbers and the size of graphs*. SIAM J. Discrete Math. 21 (2007),
  980-986.
-/

section

open Filter Asymptotics

namespace Erdos1182

/-- A graph `G` on `n` vertices is *$3$-good* (in the sense of [BEFRS80], where a connected graph
is called $m$-good if $R(K_m,G)=(m-1)(n-1)+1$, here with $m=3$) if $R(K_3,G)=2n-1$, where $K_3$ is
`(⊤ : SimpleGraph (Fin 3))`. For connected `G` one always has $R(K_3,G)\ge 2n-1$ (see
`erdos_1182.variants.ramsey_ge`), so this says that the Ramsey number attains its lower bound.

[Er78, p. 33] states the problem for arbitrary graphs $G(n;\ell)$ with $R(K_3,G)\le 2n-1$; for
connected graphs this is the same as `IsTriangleGood`, and we follow [BEFRS80] and the problem
page in restricting to connected graphs. We only apply `IsTriangleGood` to connected graphs, which
have a vertex, so the natural-number subtraction is harmless. -/
def IsTriangleGood {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  SimpleGraph.graphRamsey (⊤ : SimpleGraph (Fin 3)) G = 2 * n - 1

/-- $f(n)$: the largest number of edges of a connected $3$-good graph on $n$ vertices (this is
$g(n)$ in [BEFRS80]). A graph on $n$ vertices has at most $\binom n2$ edges and a path is
$3$-good (`erdos_1182.variants.chvatal`), so for $n\ge1$ the set is nonempty and bounded and
`sSup` is a genuine maximum. For $n=0$ there is no connected graph and `f 0 = 0`. -/
noncomputable def f (n : ℕ) : ℕ :=
  sSup {q : ℕ | ∃ G : SimpleGraph (Fin n), G.Connected ∧ G.edgeSet.ncard = q ∧ IsTriangleGood G}

/-- $F(n)$: the largest $q\le\binom n2$ such that every connected graph on $n$ vertices with at
most $q$ edges is $3$-good (this is $f(n)$ in [BEFRS80]). The set below is downward closed, so
`sSup` is its maximum; for $n\ge3$ it equals one less than the least number of edges of a
connected graph on $n$ vertices that is not $3$-good.

The condition $q\le\binom n2$ is only needed for $n\le2$, where every connected graph is
$3$-good: it gives `F 2 = 1`, as in the table of [BEFRS80], and `F 0 = F 1 = 0`. For $n\ge3$ it is
automatic, because the connected graph $K_n$ is not $3$-good (the complement of the odd cycle
$C_{2n-1}$ shows $R(K_3,K_n)>2n-1$). -/
noncomputable def F (n : ℕ) : ℕ :=
  sSup {q : ℕ | q ≤ n.choose 2 ∧
    ∀ G : SimpleGraph (Fin n), G.Connected → G.edgeSet.ncard ≤ q → IsTriangleGood G}

noncomputable def erdos_1182.parts.i.answer : ℕ → ℝ :=
  fun n ↦ (n : ℝ) ^ (3 / 2 : ℝ) * Real.sqrt (Real.log n)

def erdos_1182.parts.ii.answer : ℕ → ℝ := fun n ↦ (n : ℝ)

/--
Brandt [Br96] expects that for all large $n$ we have $2n<F(n)<6n$ (as recorded on the problem
page).
-/
theorem _root_.eureka_erdos_1182 :
    ∀ᶠ n : ℕ in atTop, 2 * n < F n ∧ F n < 6 * n := by
  sorry
