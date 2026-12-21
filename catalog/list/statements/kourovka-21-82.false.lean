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

/-! Eureka open problem `kourovka-21-82`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_82.lean` at 5f895c05f41b, theorem `kourovka_21_82`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.82

by A. Lubotzky

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.82.

- [CLT26] W. Y. Chen, A. Lubotzky and Pham Huu Tiep, *Finite simple characteristic quotients of
  the free group of rank 2*, Comment. Math. Helv., 101, no. 2 (2026), 305–344,
  [arXiv:2308.14302](https://arxiv.org/abs/2308.14302).

See also Problem 21.81 of the notebook, Wiegold's conjecture. It implies this conjecture, because
for $n \geqslant 3$ a finite simple group is a quotient of $F_n$ by more than one normal subgroup.
-/

section

namespace Kourovka.«21.82»

/-- The negation of `eureka_kourovka_21_82`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_21_82_false :
    ¬ (∀ n : ℕ, 3 ≤ n →
      ∀ (Γ : Type) (_ : Group Γ), Finite Γ → IsSimpleGroup Γ →
        ∀ f : FreeGroup (Fin n) →* Γ, Function.Surjective f → ¬ f.ker.Characteristic) := by
  sorry
