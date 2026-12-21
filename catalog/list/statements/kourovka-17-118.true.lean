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

/-! Eureka open problem `kourovka-17-118`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/17_118.lean` at 5f895c05f41b, theorem `kourovka_17_118`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 17.118

by E. I. Khukhro

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 17.118.
-/

section

namespace Kourovka.«17.118»

/--
Suppose that a finite $p$-group $G$ has a subgroup of exponent $p$ and of index $p$. Must $G$
also have a characteristic subgroup of exponent $p$ and of index bounded in terms of $p$?

A subgroup has exponent $p$ if $x^p = 1$ for all its elements; this also allows the trivial
subgroup, which does not change the question (a nontrivial $G$ has the nontrivial characteristic
subgroup of central elements of order dividing $p$). The bound is a function $f$ of $p$ alone, the
same for all such groups $G$.
-/
theorem _root_.eureka_kourovka_17_118 :
    ∃ f : ℕ → ℕ, ∀ (p : ℕ), p.Prime → ∀ (G : Type) (_ : Group G), Finite G → IsPGroup p G →
      (∃ H : Subgroup G, H.index = p ∧ ∀ x ∈ H, x ^ p = 1) →
        ∃ K : Subgroup G, K.Characteristic ∧ (∀ x ∈ K, x ^ p = 1) ∧ K.index ≤ f p := by
  sorry
