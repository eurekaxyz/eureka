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

/-! Eureka open problem `paper-selfdualcode72`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/SelfDualCode72.lean` at 5f895c05f41b, theorem `self_dual_code_72`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sloane's binary self-dual code problem

Sloane asks whether a binary self-dual linear code of length $72$ and dimension $36$
can have minimum Hamming distance $16$. Duality uses the standard binary dot product.

Sloane also requires every codeword to have weight divisible by four. This follows
from Rains's Theorem 5 with $m = 3$, since every binary self-dual code with parameters
$[24m,12m,4m+4]$ is doubly even.

*References:*
* N. J. A. Sloane, *Is there a $(72,36)$ $d = 16$ self-dual code?*,
  [IEEE Trans. Inf. Theory 19 (1973), p. 251](https://doi.org/10.1109/TIT.1973.1054975).
* E. M. Rains, [Shadow bounds for self-dual codes](https://doi.org/10.1109/18.651000),
  Theorem 5, p. 136.
* J.-H. Baek and J.-L. Kim, *The automorphism group of a self-dual $[72,36,16]$ code
  has order at most 2*, [Sections 1 and 2](https://arxiv.org/abs/2612.10610).
-/

section

namespace SelfDualCode72

/-- The minimum distance of a linear code is the least weight of a nonzero word. -/
def HasMinimumDistance {n : ℕ} (C : Submodule (ZMod 2) (Fin n → ZMod 2)) (d : ℕ) : Prop :=
  IsLeast {w | ∃ x ∈ C, x ≠ 0 ∧ hammingNorm x = w} d

/-- The negation of `eureka_paper_selfdualcode72`: settling the problem the other way. -/
theorem _root_.eureka_paper_selfdualcode72_false :
    ¬ (∃ C : Submodule (ZMod 2) (Fin 72 → ZMod 2),
      Module.finrank (ZMod 2) C = 36 ∧
      C = C.orthogonalBilin (dotProductBilin (ZMod 2) (ZMod 2)) ∧
      HasMinimumDistance C 16) := by
  sorry
