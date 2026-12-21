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

/-! Eureka open problem `wiki-geodeticgraph-strongly-regular-geodetic-not-moore`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/GeodeticGraph.lean` at 5f895c05f41b, theorem `strongly_regular_geodetic_not_moore`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Strongly regular geodetic graphs

A graph is geodetic if any two vertices are joined by a unique shortest path. A non-complete
strongly regular graph is geodetic exactly when any two non-adjacent vertices have exactly one
common neighbour, that is, when $\mu = 1$.

The known strongly regular geodetic graphs are the $5$-cycle, the Petersen graph and the
Hoffman–Singleton graph. These are Moore graphs of diameter $2$. It is not known whether there
are infinitely many strongly regular geodetic graphs, or whether any of them is not a Moore graph
[BB88].

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Geodetic_graph)
- [BB88] Blokhuis, A. and Brouwer, A. E., *Geodetic graphs of diameter two*.
  Geom. Dedicata 25 (1988), 527-533.
- [DF01] Deutsch, J. and Fisher, P. H., *On strongly regular graphs with $\mu = 1$*.
  European J. Combin. 22 (2001), 303-306.
-/

section

open SimpleGraph

namespace GeodeticGraph

/-- `G` is a strongly regular geodetic graph on `n` vertices: a non-complete strongly regular
graph with $\mu = 1$. Any two non-adjacent vertices then have a unique common neighbour, so `G` is
connected and any two vertices are joined by a unique shortest path. -/
def IsStronglyRegularGeodetic {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : Prop :=
  G ≠ ⊤ ∧ ∃ k ℓ, G.IsSRGWith n k ℓ 1

/--
Is there a strongly regular geodetic graph that is not a Moore graph? A strongly regular geodetic
graph is a Moore graph exactly when it has no triangle, so we ask for one with a triangle.
-/
theorem _root_.eureka_wiki_geodeticgraph_strongly_regular_geodetic_not_moore :
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (_ : DecidableRel G.Adj),
      IsStronglyRegularGeodetic G ∧ ¬ G.CliqueFree 3 := by
  sorry
