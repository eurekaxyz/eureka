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

/-! Eureka open problem `kourovka-11-8b`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/11_8b.lean` at 5f895c05f41b, theorem `kourovka_11_8b`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 11.8(b)

by Ya. G. Berkovich

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v49)

-/

section

namespace Kourovka.«11.8b»
open CategoryTheory

/-- The irreducible complex characters of $G$, viewed as functions $G \to \mathbb{C}$. -/
def Irr₁ (G : Type) [Group G]: Set (G → ℂ)
  := {χ:  G → ℂ  | ∃ V :  FDRep ℂ G, Simple V ∧ χ = V.character }

/-- The irreducible complex characters of $G$ and $H$ have the same degrees, with multiplicities.
The bijection matches characters and preserves their values at the identity. -/
def SameDegrees (G : Type) [Group G] (H: Type) [Group H] :=
  ∃ bij: Irr₁ G ≃ Irr₁ H, ∀ χ : Irr₁ G, (bij χ).val 1 = χ.val 1

/-- Let $G$ and $H$ be finite groups with the same multiset of irreducible complex
character degrees.
Is $H$ soluble whenever $G$ is soluble? -/
theorem _root_.eureka_kourovka_11_8b :
    ∀ (G : Type) [Group G] [Finite G] (H : Type) [Group H] [Finite H],
  SameDegrees G H → Group.IsSolvable G → Group.IsSolvable H := by
  sorry
