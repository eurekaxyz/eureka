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

/-! Eureka open problem `arxiv-1102-5727-costasarray32`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1102.5727/CostasArray32.lean` at 5f895c05f41b, theorem `costas_array_32`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# A Costas array of order 32

A Costas array is a permutation matrix whose displacement vectors between pairs of dots are
all distinct. Such arrays encode frequency-hopping radar and sonar signals. Order $32$ is a
named unresolved case of the existence question.

*References:*
* K. Drakakis, [Open problems in Costas arrays](https://arxiv.org/abs/1102.5727),
  Sections 3.2.3 and 4.1, Problem 1.
* F. Gulec and V. Abolghasemi,
  [Universal Costas Matrices](https://arxiv.org/abs/2602.03407).
* [OEIS A008404](https://oeis.org/A008404).
-/

section

namespace Arxiv.«1102.5727»

/-- The signed displacement vector from dot $i$ to dot $j$ in a permutation array. -/
def displacement {n : ℕ} (f : Equiv.Perm (Fin n)) (i j : Fin n) : ℤ × ℤ :=
  ((j.val : ℤ) - i.val, ((f j).val : ℤ) - (f i).val)

/-- Distinct pairs of dots, ordered by column, have distinct displacement vectors. -/
def IsCostas {n : ℕ} (f : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j k l : Fin n, i < j → k < l →
    displacement f i j = displacement f k l → i = k ∧ j = l

instance {n : ℕ} (f : Equiv.Perm (Fin n)) : Decidable (IsCostas f) := by
  unfold IsCostas
  infer_instance

/-- The negation of `eureka_arxiv_1102_5727_costasarray32`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_1102_5727_costasarray32_false :
    ¬ (∃ f : Equiv.Perm (Fin 32), IsCostas f) := by
  sorry
