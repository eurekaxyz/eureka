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

/-! Eureka open problem `wiki-magicsquares-exists-semi-magic-square-cubes`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/MagicSquares.lean` at 5f895c05f41b, theorem `exists_semi_magic_square_cubes`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Magic Squares

*References:*

* [Magic Square of Squares - Wikipedia](https://en.wikipedia.org/wiki/Magic_square_of_squares)
* [multimagie.com](http://www.multimagie.com/English/SquaresOfSquaresSearch.htm)
* [Semi-Magic Square of Cubes](https://unsolvedproblems.org/index_files/SquareofCubes.htm)
* [Magic Square of Squares](https://static.nsta.org/pdfs/QuantumV6N3.pdf)
-/

section

namespace MagicSquares

/--
Does there exist a $3 \times 3$ semi-magic square whose entries are all distinct positive
integer cubes? A square is semi-magic if all rows and columns sum to the same total.

More precisely, we seek a $3 \times 3$ matrix with entries $a_{ij}$ such that each
$a_{ij} = n_{ij}^3$ for some positive integer $n_{ij}$, all nine cubes are distinct,
and all row sums and column sums are equal.

*Reference:*
[Semi-Magic Square of Cubes](https://unsolvedproblems.org/index_files/SquareofCubes.htm)
-/
theorem _root_.eureka_wiki_magicsquares_exists_semi_magic_square_cubes :
    ∃ m : Fin 3 → Fin 3 → ℕ, ∃ t : ℕ,
       m.Injective2 ∧
       (∀ i j, ∃ n : ℕ, 0 < n ∧ m i j = n ^ 3) ∧
       (∀ i, ∑ j, m i j = t) ∧
       (∀ j, ∑ i, m i j = t) := by
  sorry
