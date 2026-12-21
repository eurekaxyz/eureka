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

/-! Eureka open problem `kourovka-20-115`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_115.lean` at 5f895c05f41b, theorem `kourovka_20_115`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.115

by T. Wilde

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 20.115.

- [Wi06] T. Wilde, *Orders of elements and zeros and heights of characters in a finite group*,
  [arXiv:math/0604337](https://arxiv.org/abs/math/0604337).
- [MNT26] G. Malle, G. Navarro and Pham Huu Tiep, *Zeros of characters and orders of elements in
  finite groups*, [arXiv:2605.04513](https://arxiv.org/abs/2605.04513).
-/

section

namespace Kourovka.«20.115»

open CategoryTheory

/-- The negation of `eureka_kourovka_20_115`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_20_115_false :
    ¬ (∀ (G : Type) (_ : Group G) (_ : Finite G) (V : FDRep ℂ G), Simple V →
      ∀ x : G, V.character x ≠ 0 → orderOf x * Module.finrank ℂ V ∣ Nat.card G) := by
  sorry
