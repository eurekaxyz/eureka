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

/-! Eureka open problem `erdos-917-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/917.lean` at 5f895c05f41b, theorem `erdos_917.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 917

*References:*
- [erdosproblems.com/917](https://www.erdosproblems.com/917)
- [Er69b] Erdős, P., *Problems and results in chromatic graph theory*. Proof Techniques in Graph
  Theory (Proc. Second Ann Arbor Graph Theory Conf., Ann Arbor, Mich., 1968) (1969), 27-35.
  [PDF](https://www.renyi.hu/~p_erdos/1969-13.pdf)
- [Er93] Erdős, P., *Some of my favorite solved and unsolved problems in graph theory*.
  Quaestiones Math. 16 (1993), 333-350.
- [Di52] Dirac, G. A., *A property of $4$-chromatic graphs and some remarks on critical graphs*.
  J. London Math. Soc. 27 (1952), 85-92.
- [To70] Toft, B., *On the maximal number of edges of critical $k$-chromatic graphs*. Studia Sci.
  Math. Hungar. 5 (1970), 461-470.
- [St87] Stiebitz, M., *Subgraphs of colour-critical graphs*. Combinatorica 7 (1987), 303-312.
- [LMY23] Luo, C., Ma, J. and Yang, T., *On the maximum number of edges in $k$-critical graphs*.
  Combin. Probab. Comput. 32 (2023), 900-911.
  [arXiv:2301.01656](https://arxiv.org/abs/2301.01656)

The question is due to Erdős [Er69b, p. 28]; see also [Er93, p. 341]. See also
[erdosproblems.com/944](https://www.erdosproblems.com/944) and
[erdosproblems.com/1032](https://www.erdosproblems.com/1032).
-/

section

open Filter Asymptotics

namespace Erdos917

/-- A graph `G` is `k`-critical if it has chromatic number `k` and every proper subgraph has
chromatic number less than `k`. For a finite graph a proper subgraph misses a vertex or an edge, so
this holds iff `G.IsCritical k` (deleting any vertex lowers the chromatic number) and deleting any
edge lowers the chromatic number.

The definition of Dirac quoted in [Er69b] uses only the edge condition. That would allow isolated
vertices, and then $f_k(n)$ below would be a running maximum. We use the standard notion, which is
also the one in [LMY23]. -/
def IsKCritical {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  G.IsCritical k ∧ ∀ e ∈ G.edgeSet, G.IsCriticalEdge e

/-- $f_k(n)$ is the largest number of edges of a `k`-critical graph on `n` vertices. A graph on `n`
vertices has at most $\binom{n}{2}$ edges, so the `sSup` is a maximum whenever such a graph exists.
If there is none (for example if $n < k$), the value is `0`. -/
noncomputable def f (k n : ℕ) : ℕ :=
  sSup {m : ℕ | ∃ G : SimpleGraph (Fin n), IsKCritical G k ∧ G.edgeSet.ncard = m}

/-- The conjectured value $\frac{1}{2}\left(1-\frac{1}{\lfloor k/3\rfloor}\right)n^2$ of $f_k(n)$
for $k \geq 6$. It is also used for $k = 3$ in `erdos_917.variants.erdos_three_dvd`, where it is
$0$. -/
noncomputable def conjecturedValue (k n : ℕ) : ℝ :=
  1 / 2 * (1 - 1 / ((k / 3 : ℕ) : ℝ)) * (n : ℝ) ^ 2

/-- The constant $\delta_k$ of the constructions below: $\delta_k = 0$ if $k \equiv 0 \pmod 3$,
$\delta_k = 1/7$ if $k \equiv 1 \pmod 3$ and $\delta_k = 24/69$ if $k \equiv 2 \pmod 3$. -/
noncomputable def delta (k : ℕ) : ℝ :=
  if k % 3 = 0 then 0 else if k % 3 = 1 then 1 / 7 else 24 / 69

/--
Let $k\geq 4$ and $f_k(n)$ be the largest number of edges in a graph on $n$ vertices which has
chromatic number $k$ and is critical (i.e. deleting any edge reduces the chromatic number).

Is it true that
$$f_6(n)\sim n^2/4?$$

This is the second part.
-/
theorem _root_.eureka_erdos_917_parts_ii :
    (fun n : ℕ ↦ (f 6 n : ℝ)) ~[atTop] (fun n : ℕ ↦ (n : ℝ) ^ 2 / 4) := by
  sorry
