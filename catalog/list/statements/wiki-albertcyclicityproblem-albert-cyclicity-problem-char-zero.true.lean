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

/-! Eureka open problem `wiki-albertcyclicityproblem-albert-cyclicity-problem-char-zero`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/AlbertCyclicityProblem.lean` at 5f895c05f41b, theorem `albert_cyclicity_problem.variants.char_zero`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Albert's cyclicity problem for prime-degree division algebras

Over a base field $K$, let $D$ be a finite-dimensional central division $K$-algebra of degree $n$,
so $\dim_K D = n^2$. By [GS17, Proposition 2.5.2], $D$ is a *cyclic algebra* over $K$ precisely
when $D$ embeds a cyclic Galois field extension $L / K$ of degree $[L : K] = n$.

Every central division algebra of degree $2$ (a quaternion division algebra) is cyclic, and
Wedderburn [We21] and Albert [Al39, Chapter XI] proved that every central division algebra of
degree $3$ is cyclic. By contrast, Albert constructed non-cyclic division algebras of composite
degree $4$. Albert's cyclicity problem asks whether every prime-degree central division algebra
with degree $p \ge 5$ over an arbitrary base field $K$ must be cyclic.

*References:*
- [Wikipedia: Brauer group](https://en.wikipedia.org/wiki/Brauer_group#Cyclic_algebras)
- [We21] J. H. M. Wedderburn, *On division algebras*, Trans. Amer. Math. Soc. **22** (1921),
  129–135.
- [Al39] A. A. Albert, *Structure of Algebras*, AMS Colloquium Publications **24**, Amer. Math.
  Soc., 1939.
- [GS17] P. Gille and T. Szamuely, *Central Simple Algebras and Galois Cohomology*, 2nd ed.,
  Cambridge Studies in Advanced Mathematics **165**, Cambridge Univ. Press, 2017.
-/

section

namespace AlbertCyclicityProblem

universe u

/-- A finite-dimensional division $K$-algebra $D$ is *cyclic* if it admits a $K$-algebra
embedding from a finite cyclic Galois extension $L / K$ satisfying $[L : K]^2 = [D : K]$
(a cyclic maximal subfield when $D$ is central over $K$; see [GS17, Proposition 2.5.2]). Centrality
(`Algebra.IsCentral K D`) is assumed separately in the theorems below rather than bundled into this
predicate. -/
def IsCyclicDivisionAlgebra (K : Type u) [Field K] (D : Type u) [DivisionRing D]
    [Algebra K D] : Prop :=
  ∃ (L : Type u) (_ : Field L) (_ : Algebra K L) (_ : FiniteDimensional K L),
    Nonempty (L →ₐ[K] D) ∧
    IsGalois K L ∧
    IsCyclic (L ≃ₐ[K] L) ∧
    Module.finrank K L ^ 2 = Module.finrank K D

/-- Characteristic-zero specialization of `albert_cyclicity_problem` [GS17] (not stated
separately on Wikipedia): is every prime-degree central division $K$-algebra with prime degree
$p \ge 5$ and $\operatorname{char} K = 0$ cyclic? Compare also
`SymbolLengthMilnorKTheory.symbol_length_problem.variants.degree_two_isLeast` for the single-symbol
question over $\mathbb{C}(x_1, x_2)$. -/
theorem _root_.eureka_wiki_albertcyclicityproblem_albert_cyclicity_problem_char_zero :
    ∀ (p : ℕ), p.Prime → 5 ≤ p →
      ∀ (K D : Type) [Field K] [CharZero K] [DivisionRing D] [Algebra K D]
        [Algebra.IsCentral K D] [FiniteDimensional K D],
        Module.finrank K D = p ^ 2 → IsCyclicDivisionAlgebra K D := by
  sorry
