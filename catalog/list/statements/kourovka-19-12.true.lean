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

/-! Eureka open problem `kourovka-19-12`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/19_12.lean` at 5f895c05f41b, theorem `kourovka_19_12`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 19.12

by M. Bezerra, Z. Halasi, A. Maróti, S. Sidki

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 19.12.
-/

section

namespace Kourovka.«19.12»

open Pointwise

/--
A finite group $G$ is called conjugacy-expansive if for every normal subset $N$ and conjugacy
class $C$ of $G$ the normal set $NC$ contains at least as many conjugacy classes of $G$ as $N$
does.

A subset is normal if it is closed under conjugation, so it is a union of conjugacy classes.
-/
def IsConjugacyExpansive (G : Type*) [Group G] : Prop :=
  ∀ N : Set G, (∀ g x : G, x ∈ N → g * x * g⁻¹ ∈ N) → ∀ C : ConjClasses G,
    Nat.card {D : ConjClasses G // D.carrier ⊆ N} ≤
      Nat.card {D : ConjClasses G // D.carrier ⊆ N * C.carrier}

/--
A finite group $G$ is called conjugacy-expansive if for every normal subset $N$ and conjugacy
class $C$ of $G$ the normal set $NC$ contains at least as many conjugacy classes of $G$ as $N$
does. Is it true that every finite simple group is conjugacy-expansive?

For an abelian group every conjugacy class has one element and $|NC| = |N|$, so the question is
about non-abelian simple groups.
-/
theorem _root_.eureka_kourovka_19_12 :
    ∀ (G : Type) (_ : Group G), Finite G → IsSimpleGroup G → IsConjugacyExpansive G := by
  sorry
