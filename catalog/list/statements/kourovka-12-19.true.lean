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

/-! Eureka open problem `kourovka-12-19`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/12_19.lean` at 5f895c05f41b, theorem `kourovka_12_19`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 12.19

by R. I. Grigorchuk

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 12.19.
-/

section

namespace Kourovka.«12.19»

/--
Is it true that, for every $n\geqslant 2$ and every two epimorphisms $\varphi$ and $\psi$ of a
free group $F_{2n}$ of rank $2n$ onto $F_{n}\times F_{n}$, there exists an automorphism $\alpha$
of $F_{2n}$ such that $\alpha\varphi=\psi$?

Maps are written on the right in the Notebook, so $\alpha\varphi$ means "first $\alpha$, then
$\varphi$", that is `φ.comp α`.
-/
theorem _root_.eureka_kourovka_12_19 :
    ∀ n : ℕ, 2 ≤ n →
      ∀ φ ψ : FreeGroup (Fin (2 * n)) →* FreeGroup (Fin n) × FreeGroup (Fin n),
        Function.Surjective φ → Function.Surjective ψ →
          ∃ α : FreeGroup (Fin (2 * n)) ≃* FreeGroup (Fin (2 * n)),
            φ.comp α.toMonoidHom = ψ := by
  sorry
