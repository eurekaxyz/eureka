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

/-! Eureka open problem `kourovka-21-113a`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_113a.lean` at 5f895c05f41b, theorem `kourovka_21_113a`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 21.113(a)

by G. Robinson

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 21.113.

- [Ro25] G. R. Robinson, *A generalized character related to the local structure and
  representation theory of a finite group*,
  [arXiv:2505.03976](https://arxiv.org/abs/2505.03976) (2025).
-/

section

namespace Kourovka.«21.113a»

/--
The class function $\Psi_{p,G}$ of $G$ which vanishes on all $p$-singular elements of $G$ and
whose value at each $p$-regular element $x$ of $G$ is the number of $p$-elements of $C_{G}(x)$.

An element is $p$-singular if $p$ divides its order, and it is a $p$-element if its order is a
power of $p$.
-/
noncomputable def Psi (p : ℕ) (G : Type) [Group G] (x : G) : ℂ :=
  if p ∣ orderOf x then 0
  else (Nat.card {y : G // Commute x y ∧ ∃ k : ℕ, orderOf y = p ^ k} : ℂ)

/-- The negation of `eureka_kourovka_21_113a`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_21_113a_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G → ∀ p : ℕ, p.Prime →
      ∃ V : FDRep ℂ G, V.character = Psi p G) := by
  sorry
