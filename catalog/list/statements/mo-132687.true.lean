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

/-! Eureka open problem `mo-132687`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Mathoverflow/132687.lean` at 5f895c05f41b, theorem `mathoverflow_132687`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Superstable configurations in Conway's Game of Life

In [MathOverflow question 132687](https://mathoverflow.net/questions/132687#question),
Joel David Hamkins asks (Question 1) whether there exists a superstable pattern in Conway's Game
of Life: a finite pattern containing a live cell that must eventually return at the same
coordinates under every possible choice of the initial exterior. The post leaves the answer open;
here we formalize Question 1 as an open existence question. Exterior boards may have infinitely
many live cells.

In an answer on the same thread, Noam D. Elkies discusses the related question of keeping a
particular cell alive at every tick regardless of the initial exterior.
-/

section

namespace Mathoverflow132687

/-- Coordinates of a cell on the square lattice. -/
abbrev Cell := ℤ × ℤ

/-- A board records the state of every cell, with `true` meaning alive. -/
abbrev Board := Cell → Bool

/-- The eight Moore-neighborhood offsets. -/
def offsets : Finset Cell :=
  {(-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1)}

/-- One synchronous B3/S23 update. At each cell only eight neighboring bits are read. -/
def step (b : Board) (p : Cell) : Bool :=
  let n := (offsets.filter fun d ↦ b (p - d)).card
  decide (n = 3 ∨ n = 2 ∧ b p = true)

/-- The board with precisely the members of `s` alive. -/
def boardOf (s : Finset Cell) : Board := fun p ↦ decide (p ∈ s)

/-- A finite step checks the union of the neighborhoods of the currently living cells. -/
def finiteStep (s : Finset Cell) : Finset Cell :=
  (s.biUnion fun q ↦ offsets.image (q + ·)).filter (fun p ↦ step (boardOf s) p)

/-- Occurrence specifies both live and dead cells on a finite window. -/
def Matches (window live : Finset Cell) (b : Board) : Prop :=
  window.filter (fun p ↦ b p) = live

/-- A superstable pattern has a live cell and returns on the same window at a positive time
for every initial board which matches it. The return time may depend on the whole board.
The cells in `window \\ live` are prescribed dead. Starting from an arbitrary occurrence
at time zero suffices because the update is autonomous. -/
def IsSuperstable (window live : Finset Cell) : Prop :=
  live.Nonempty ∧ live ⊆ window ∧ ∀ b : Board, Matches window live b →
    ∃ t : ℕ, 0 < t ∧ Matches window live (step^[t] b)

/-- Does there exist a finite superstable pattern containing a live cell (Question 1), i.e., a
pattern on a finite window that must eventually return at the same coordinates under every
possible choice of the initial exterior? -/
theorem _root_.eureka_mo_132687 :
    ∃ window live : Finset Cell, IsSuperstable window live := by
  sorry
