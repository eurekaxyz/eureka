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

/-! Eureka open problem `kourovka-2-80`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/2_80.lean` at 5f895c05f41b, theorem `kourovka_2_80`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 2.80

by S. N. Chernikov

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 2.80.
-/

section

namespace Kourovka.«2.80»

/--
Does every non-trivial group satisfying the normalizer condition contain a non-trivial abelian
normal subgroup?

A group satisfies the normalizer condition if every proper subgroup is properly contained in its
normalizer.
-/
theorem _root_.eureka_kourovka_2_80 :
    ∀ (G : Type) (_ : Group G), Nontrivial G → NormalizerCondition G →
      ∃ N : Subgroup G, N.Normal ∧ N ≠ ⊥ ∧ IsMulCommutative N := by
  sorry
