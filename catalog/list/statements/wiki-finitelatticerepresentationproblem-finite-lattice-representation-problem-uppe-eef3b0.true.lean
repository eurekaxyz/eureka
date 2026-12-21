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

/-! Eureka open problem `wiki-finitelatticerepresentationproblem-finite-lattice-representation-problem-uppe-eef3b0`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/FiniteLatticeRepresentationProblem.lean` at 5f895c05f41b, theorem `finite_lattice_representation_problem.variants.upper_interval`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Finite lattice representation problem

Grätzer and Schmidt (1963) showed that algebraic lattices coincide up to isomorphism with
congruence lattices of universal algebras. Restricting to finite carriers asks if every finite
nonempty lattice $L$ can be realized as $\operatorname{Con}(A)$ for a finite algebra $A$.

This module formalises the equivalent subgroup-interval formulation established by Pálfy and
Pudlák [PP80]: every finite nonempty lattice $L$ arises as $\operatorname{Con}(A)$ for a finite
algebra $A$ precisely when every finite nonempty lattice $L$ embeds isomorphically onto a subgroup
interval $[H, K]$ inside $\operatorname{Sub}(G)$ for a finite group $G$, or equivalently onto an
upper subgroup interval $[H, \top]$.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Finite_lattice_representation_problem)
- [Wikipedia](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics#Algebra)
- [PP80] P. P. Pálfy and P. Pudlák, *Congruence lattices of finite algebras and intervals in
  subgroup lattices of finite groups*, Algebra Universalis **11** (1980), no. 1, 22–27,
  [DOI 10.1007/BF02483080](https://doi.org/10.1007/BF02483080).
-/

section

namespace FiniteLatticeRepresentationProblem

/-- A lattice `L` is representable as a finite-group subgroup interval if there exist a finite
group `G` and subgroups `H ≤ K` of `G` with `L` order-isomorphic to `Set.Icc H K`. -/
def IsSubgroupLatticeInterval (L : Type*) [Lattice L] : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : Finite G) (H K : Subgroup G),
    H ≤ K ∧ Nonempty (L ≃o Set.Icc H K)

/-- **Upper-interval variant** ([PP80]; see `isSubgroupLatticeInterval_iff_exists_Icc_top`). Is
every finite nonempty lattice $L$ order-isomorphic to the overgroup interval `Set.Icc H ⊤` for
some finite group $G$ and subgroup $H \le G$? (Stated in [PP80] rather than on Wikipedia.) -/
theorem _root_.eureka_wiki_finitelatticerepresentationproblem_finite_lattice_representation_problem_uppe_eef3b0 :
    ∀ (L : Type) [Lattice L] [Finite L] [Nonempty L],
      ∃ (G : Type) (_ : Group G) (_ : Finite G) (H : Subgroup G),
        Nonempty (L ≃o Set.Icc H ⊤) := by
  sorry
