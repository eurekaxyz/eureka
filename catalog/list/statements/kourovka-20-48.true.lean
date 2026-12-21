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

/-! Eureka open problem `kourovka-20-48`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/20_48.lean` at 5f895c05f41b, theorem `kourovka_20_48`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 20.48

by M. Lewis

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 20.48.
-/

section

namespace Kourovka.«20.48»

/--
Suppose that $P$ is a finite $p$-group with a non-trivial partition (which is equivalent to
having proper Hughes subgroup $H_{p}(P):=\langle g\in P\mid g^{p}\neq 1\rangle\neq P$). If $P$
admits a fixed-point-free automorphism of prime order, must $P$ be of exponent $p$?

The statement uses the Hughes subgroup. An automorphism is fixed-point-free if it fixes only the
identity element. Its order may be any prime.

A group $P$ with $H_p(P) \neq P$ is not trivial, so it has exponent $p$ exactly when $g^p = 1$
for all $g \in P$.
-/
theorem _root_.eureka_kourovka_20_48 :
    ∀ (P : Type) (_ : Group P), Finite P → ∀ p : ℕ, p.Prime → IsPGroup p P →
      Subgroup.closure {g : P | g ^ p ≠ 1} ≠ ⊤ →
      (∃ φ : MulAut P, (orderOf φ).Prime ∧ ∀ g : P, φ g = g → g = 1) →
      Monoid.exponent P = p := by
  sorry
