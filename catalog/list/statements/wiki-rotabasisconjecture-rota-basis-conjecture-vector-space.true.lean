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

/-! Eureka open problem `wiki-rotabasisconjecture-rota-basis-conjecture-vector-space`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/RotaBasisConjecture.lean` at 5f895c05f41b, theorem `rota_basis_conjecture.variants.vector_space`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Rota's basis conjecture

Let $M$ be a matroid of rank $n$ with $n$ disjoint bases $B_1, \dots, B_n$. Rota conjectured that
there are $n$ disjoint bases $C_1, \dots, C_n$ such that each $C_i$ contains exactly one element of
each $B_j$. Equivalently, the elements of the $B_j$ can be arranged in an $n \times n$ matrix whose
rows are the $B_j$ and whose columns are also bases.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Rota%27s_basis_conjecture)
- [Open Problem Garden](http://www.openproblemgarden.org/op/rotas_basis_conjecture)
- [HR94] Huang, R. and Rota, G.-C., *On the relations of various conjectures on Latin squares and
  straightening coefficients*. Discrete Math. 128 (1994), 225-236, Conjecture 4.
- [Cha95] Chan, W., *An exchange property of matroid*. Discrete Math. 146 (1995), 299-302.
- [GeHu06] Geelen, J. and Humphries, P. J., *Rota's basis conjecture for paving matroids*.
  SIAM J. Discrete Math. 20 (2006), 1042-1045.
- [Gly10] Glynn, D. G., *The conjectures of Alon-Tarsi and Rota in dimension prime minus one*.
  SIAM J. Discrete Math. 24 (2010), 394-399.
- [BKPS20] Bucić, M., Kwan, M., Pokrovskiy, A. and Sudakov, B., *Halfway to Rota's basis
  conjecture*. Int. Math. Res. Not. IMRN (2020).
  [arXiv:1810.07462](https://arxiv.org/abs/1810.07462)
- [McG24] McGuinness, S., *Rota's basis conjecture for matroids with density close to one*.
  Adv. in Appl. Math. 152 (2024), 102593.
-/

section

namespace RotaBasisConjecture

open Function

/--
The vector space version [HR94, Conjecture 4]: if $B_1, \dots, B_n$ are bases of an
$n$-dimensional vector space $V$, written as rows of an $n \times n$ array, then the entries of
each row can be permuted so that every column is also a basis of $V$. Vectors may repeat across
the $B_i$.

[HR94] states this over an infinite field. The statement here allows any field, which is the
case of `rota_basis_conjecture` for matroids representable over that field.
-/
theorem _root_.eureka_wiki_rotabasisconjecture_rota_basis_conjecture_vector_space {K V : Type*} [Field K] [AddCommGroup V] [Module K V] (n : ℕ) (hV : Module.finrank K V = n) (B : Fin n → Fin n → V) (hB : ∀ i, LinearIndependent K (B i)) :
    ∃ σ : Fin n → Equiv.Perm (Fin n), ∀ j, LinearIndependent K fun i ↦ B i (σ i j) := by
  sorry
