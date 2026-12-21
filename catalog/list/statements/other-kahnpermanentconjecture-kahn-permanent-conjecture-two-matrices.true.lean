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

/-! Eureka open problem `other-kahnpermanentconjecture-kahn-permanent-conjecture-two-matrices`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Other/KahnPermanentConjecture.lean` at 5f895c05f41b, theorem `kahn_permanent_conjecture.variants.two_matrices`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Kahn's permanent conjecture

The permanent rank of a matrix is the size of its largest square submatrix with nonzero
permanent. Kahn conjectured that for every nonsingular $n \times n$ matrix $A$ over any field,
the $n \times 2n$ matrix $[A \; A]$ has permanent rank $n$, that is, some $n \times n$ submatrix
of $[A \; A]$ has nonzero permanent [Yu99], [Ki08]. The conjecture implies the Alon–Jaeger–Tarsi
conjecture [NP21], and it is open [ABGL26, Conjecture 26].

In characteristic $2$ the permanent equals the determinant, so the conjecture holds. It also
holds in characteristic $3$ [Yu99], [Ki08]. Yu proved that the permanent rank of a nonsingular
$n \times n$ matrix is at least $n/2$ and that the permanent rank of $[A \; B]$ for nonsingular
$A$ and $B$ is at least $3n/4$ [Yu99]. The Open Problem Garden page suggests the same conclusion
for $[A \; B]$ with $A$ and $B$ both nonsingular, crediting the idea to Yu; over $\mathbb{Z}_3$
this is a conjecture of Alon, Linial and Meshulam [ALM91], [Yu99].

Theorem numbers for [Yu99] refer to the preprint version, DIMACS Technical Report 98-42, which
assumes characteristic different from $2$; the statements below hold in characteristic $2$ as
well, since there the permanent equals the determinant.

*References:*
* [Open Problem Garden](https://www.openproblemgarden.org/op/the_permanent_conjecture)
* [AT89] Alon, N., Tarsi, M. (1989). "A nowhere-zero point in linear mappings." *Combinatorica*
  9, pp. 393--395.
* [ALM91] Alon, N., Linial, N., Meshulam, R. (1991). "Additive bases of vector spaces over prime
  fields." *J. Combin. Theory Ser. A* 57, pp. 203--210.
* [Yu99] Yu, Y. (1999). "The permanent rank of a matrix." *J. Combin. Theory Ser. A* 85,
  pp. 237--242.
* [Ki08] Kirkup, G. A. (2008). "Minimal primes over permanental ideals." *Trans. Amer. Math.
  Soc.* 360, pp. 3751--3771. [arXiv:math/0510025](https://arxiv.org/abs/math/0510025)
* [NP21] Nagy, J., Pach, P. P. (2021). "The Alon–Jaeger–Tarsi conjecture via group ring
  identities." [arXiv:2107.03956](https://arxiv.org/abs/2107.03956)
* [ABGL26] Anholcer, M., Bosek, B., Gutowski, G., Lasoń, M., Przybyło, J., Serra, O.,
  Tuczyński, M., Vena, L., Zając, M. (2026). "Alon–Tarsi for hypergraphs." *Electron. J.
  Combin.* 33. [arXiv:2501.00157](https://arxiv.org/abs/2501.00157)
-/

section

open Matrix

namespace KahnPermanentConjecture

/-- The two-matrix version suggested on the Open Problem Garden page: for nonsingular $A$ and $B$,
some $n \times n$ submatrix of $[A \; B]$ has nonzero permanent. Over $\mathbb{Z}_3$ this is a
conjecture of Alon, Linial and Meshulam [ALM91], [Yu99]. -/
theorem _root_.eureka_other_kahnpermanentconjecture_kahn_permanent_conjecture_two_matrices :
    ∀ (F : Type) [Field F] (n : ℕ) (A B : Matrix (Fin n) (Fin n) F), A.det ≠ 0 → B.det ≠ 0 →
      ∃ c : Fin n ↪ Fin n ⊕ Fin n, ((fromCols A B).submatrix id c).permanent ≠ 0 := by
  sorry
