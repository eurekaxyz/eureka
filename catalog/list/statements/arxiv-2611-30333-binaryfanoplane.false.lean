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

/-! Eureka open problem `arxiv-2611-30333-binaryfanoplane`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2611.30333/BinaryFanoPlane.lean` at 5f895c05f41b, theorem `binary_fano_plane`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The binary analogue of the Fano plane

Can one choose three-dimensional subspaces of $\mathbb F_2^7$ so that each two-dimensional
subspace lies in exactly one of them? This is the existence question for a binary
$2$-$(7,3,1)_2$ subspace design.

*Reference:* S. Kurz, *Alpha-points of a putative binary q-analog of the Fano plane*,
[Section 1](https://arxiv.org/abs/2611.30333).
-/

section

namespace Arxiv.«2611.30333»

/-- In an $S_2(2,3,n)$, the blocks are three-dimensional and cover each two-dimensional
subspace exactly once. -/
def IsBinarySteinerSystem (n : ℕ) (D : Set (Submodule (ZMod 2) (Fin n → ZMod 2))) : Prop :=
  (∀ B ∈ D, Module.finrank (ZMod 2) B = 3) ∧
  ∀ L : Submodule (ZMod 2) (Fin n → ZMod 2), Module.finrank (ZMod 2) L = 2 →
    ∃! B ∈ D, L ≤ B

/-- The negation of `eureka_arxiv_2611_30333_binaryfanoplane`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2611_30333_binaryfanoplane_false :
    ¬ (∃ D, IsBinarySteinerSystem 7 D) := by
  sorry
