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

/-! Eureka open problem `kourovka-15-29`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/15_29.lean` at 5f895c05f41b, theorem `kourovka_15_29`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 15.29

by Ya. G. Berkovich

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 15.29.
-/

section

namespace Kourovka.«15.29»

/--
(A. Mann). The dihedral group of order $8$ is isomorphic to its own automorphism group. Are
there other non-trivial finite $p$-groups with this property?

Here $p$ is any prime. The dihedral group of order $8$ is `DihedralGroup 4`. The trivial group is
isomorphic to its automorphism group, so the problem excludes it.
-/
theorem _root_.eureka_kourovka_15_29 :
    ∃ (G : Type) (_ : Group G) (p : ℕ), Finite G ∧ p.Prime ∧ IsPGroup p G ∧ Nontrivial G ∧
      Nonempty (G ≃* MulAut G) ∧ IsEmpty (G ≃* DihedralGroup 4) := by
  sorry
