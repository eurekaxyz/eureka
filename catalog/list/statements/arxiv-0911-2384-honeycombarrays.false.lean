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

/-! Eureka open problem `arxiv-0911-2384-honeycombarrays`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/0911.2384/HoneycombArrays.lean` at 5f895c05f41b, theorem `honeycomb_array_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Twelve honeycomb arrays up to symmetry

A honeycomb array has one dot in each of $n$ consecutive rows in each of the three directions
of the hexagonal grid. All differences between distinct dots are distinct as ordered vectors.
Blackburn, Panoui, Paterson and Stinson conjecture that there are exactly twelve arrays up to
symmetry.

By Corollary 2 each array can be centered in a hexagon of radius $r$ with $2r+1$ dots.
In integer coordinates $x+y+z=0$ the rows in the three directions are the level sets of
$x,y,z$. After centering, the symmetries permute the coordinates and may negate all three.

*Reference:* S. R. Blackburn, A. Panoui, M. B. Paterson and D. R. Stinson,
[Honeycomb arrays](https://arxiv.org/abs/0911.2384), Corollary 2 and Conjecture 1.
-/

section

namespace Arxiv.«0911.2384»

/-- A centered array of radius $r$. Each coordinate takes all $2r+1$ values exactly once,
and no two ordered pairs of distinct dots have the same difference. -/
def IsHoneycomb (r : ℕ) (A : Finset (Fin 3 → ℤ)) : Prop :=
  A.card = 2 * r + 1 ∧
    (∀ p ∈ A, p 0 + p 1 + p 2 = 0) ∧
    (∀ i : Fin 3, A.image (fun p => p i) = Finset.Icc (-(r : ℤ)) (r : ℤ)) ∧
    ∀ p ∈ A, ∀ q ∈ A, ∀ u ∈ A, ∀ v ∈ A,
      p ≠ q → u ≠ v → p - q = u - v → p = u ∧ q = v

noncomputable instance (r : ℕ) (A : Finset (Fin 3 → ℤ)) : Decidable (IsHoneycomb r A) := by
  unfold IsHoneycomb
  infer_instance

/-- The images under the twelve symmetries fixing the center of the hexagonal grid. -/
def orbit (A : Finset (Fin 3 → ℤ)) : Set (Finset (Fin 3 → ℤ)) :=
  {B | ∃ σ : Equiv.Perm (Fin 3), ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
    B = A.image (fun p i => ε * p (σ i))}

/-- The three cyclic permutations of $(-1,0,1)$ form a triangle. -/
def triangle : Finset (Fin 3 → ℤ) :=
  {![-1, 0, 1], ![0, 1, -1], ![1, -1, 0]}

/-- The negation of `eureka_arxiv_0911_2384_honeycombarrays`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_0911_2384_honeycombarrays_false :
    ¬ ((orbit '' {A | ∃ r : ℕ, IsHoneycomb r A}).ncard = 12) := by
  sorry
