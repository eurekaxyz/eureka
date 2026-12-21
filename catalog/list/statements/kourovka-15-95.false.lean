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

/-! Eureka open problem `kourovka-15-95`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/15_95.lean` at 5f895c05f41b, theorem `kourovka_15_95`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 15.95

by E. I. Khukhro

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 15.95.

- [MP96] A. Mann and C. E. Praeger, *Transitive permutation groups of minimal movement*,
  J. Algebra, 181 (1996), 903–911.
- [HKKP99] A. Hassani, M. Khayaty, E. I. Khukhro and C. E. Praeger, *Transitive permutation
  groups with bounded movement having maximal degree*, J. Algebra, 214, no. 1 (1999), 317–337.
-/

section

namespace Kourovka.«15.95»

/-- The negation of `eureka_kourovka_15_95`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_15_95_false :
    ¬ (∀ (Ω : Type) (_ : Nontrivial Ω) (G : Subgroup (Equiv.Perm Ω)) (p : ℕ), p.Prime →
      Finite G → IsPGroup p G → MulAction.IsPretransitive G Ω →
      (∀ g : G, (∀ ω : Ω, g • ω ≠ ω) → orderOf g = p) →
      Monoid.exponent G = p) := by
  sorry
