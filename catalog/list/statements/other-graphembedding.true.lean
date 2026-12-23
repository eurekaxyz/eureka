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

noncomputable section

/-! Eureka open problem `other-graphembedding`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Other/GraphEmbedding.lean` at e1e1fae55a4e, theorem `graph_embedding_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Linear-size sphere triangulations containing a graph

This file formalizes a question about embedding every finite graph into a triangulation of a
fixed manifold, with the number of faces bounded linearly by the size of the graph. We use the
6-sphere suggested in the source.

*Reference:* [GitHub issue #5019](https://github.com/google-deepmind/formal-conjectures/issues/5019)
-/

section

open Geometry

namespace SimpleGraph

/-- A graph embeds as a subcomplex of a geometric simplicial complex if its vertices inject into
the vertices of the complex and every graph edge maps to a one-dimensional face. -/
def EmbedsAsSubcomplex {V 𝕜 E : Type*} [Ring 𝕜] [PartialOrder 𝕜] [AddCommGroup E]
    [Module 𝕜 E] [DecidableEq E] (G : SimpleGraph V)
    (K : SimplicialComplex 𝕜 E) : Prop :=
  ∃ f : V ↪ E, (∀ v, f v ∈ K.vertices) ∧
    ∀ ⦃v w⦄, G.Adj v w → {f v, f w} ∈ K.faces

end SimpleGraph

namespace GraphEmbedding

/-- The unit 6-sphere. -/
noncomputable abbrev SphereSix := Metric.sphere (0 : EuclideanSpace ℝ (Fin 7)) 1

/-- A geometric simplicial complex triangulates the 6-sphere if its underlying polyhedron is
homeomorphic to the unit 6-sphere. -/
def TriangulatesSphereSix {d : ℕ}
    (K : SimplicialComplex ℝ (EuclideanSpace ℝ (Fin d))) : Prop :=
  Nonempty (K.space ≃ₜ SphereSix)

/-- Is there a constant $C$ such that every nonempty finite graph with $n$ vertices and $m$ edges
embeds as a subcomplex of a triangulation of $S^6$ having at most $C(n+m)$ nonempty faces? -/
theorem _root_.eureka_other_graphembedding :
    ∃ C : ℕ, ∀ (V : Type) [Fintype V] [Nonempty V] [DecidableEq V] (G : SimpleGraph V)
      [DecidableRel G.Adj], ∃ (d : ℕ) (K : SimplicialComplex ℝ (EuclideanSpace ℝ (Fin d))),
        TriangulatesSphereSix K ∧ G.EmbedsAsSubcomplex K ∧ K.faces.Finite ∧
          K.faces.ncard ≤ C * (Fintype.card V + G.edgeFinset.card) := by
  sorry
