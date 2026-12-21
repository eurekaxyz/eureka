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

/-! Eureka open problem `arxiv-2608-12783-arithmeticinvariants`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2608.12783/ArithmeticInvariants.lean` at 5f895c05f41b, theorem `thompson_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Characterizing finite simple groups by arithmetic invariants

For a finite group $G$ let $\mathrm{eo}(G)$ be the set of element orders and $\mathrm{cs}(G)$ the
set of sizes of conjugacy classes. Shi's conjecture says that a finite group with the same order and
the same set of element orders as a finite simple group $L$ is isomorphic to $L$, and it has been
proved. Thompson's conjecture says that a finite group $G$ with trivial center and
$\mathrm{cs}(G) = \mathrm{cs}(L)$ for a nonabelian finite simple group $L$ is isomorphic to $L$. It
is proved for all finite simple groups except the alternating groups, and for the alternating groups
modulo the binary Goldbach conjecture.

*Reference:* [arxiv/2608.12783](https://arxiv.org/abs/2608.12783)
**Arithmetic invariants for finite simple and related groups**
by *Andrey V. Vasil'ev*
-/

section

namespace Arxiv.«2608.12783»

/-- The set of sizes of conjugacy classes of a group. -/
def conjClassSizes (G : Type*) [Group G] : Set ℕ :=
  {n | ∃ g : G, n = Nat.card (ConjClasses.mk g).carrier}

/-- **Thompson's conjecture.** Let $L$ be a nonabelian finite simple group and $G$ a finite group
with trivial center and the same set of conjugacy class sizes as $L$. Then $G \simeq L$. -/
theorem _root_.eureka_arxiv_2608_12783_arithmeticinvariants {G L : Type*} [Group G] [Group L] [Finite G] [Finite L] (hL : IsSimpleGroup L) (hnab : ∃ a b : L, a * b ≠ b * a) (hZ : Subgroup.center G = ⊥) (hcs : conjClassSizes G = conjClassSizes L) :
    Nonempty (G ≃* L) := by
  sorry
