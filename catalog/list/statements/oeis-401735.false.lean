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

/-! Eureka open problem `oeis-401735`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/401735.lean` at 5f895c05f41b, theorem `color_le_diagonal_max`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Greedy coloring of the square grid

Visit the points $(x,y)$ of the nonnegative integer grid in order of increasing $x+y$.
Assign each point the least nonnegative color that avoids completing an axis-parallel
square with four corners of the same color. Read each antidiagonal in increasing $x$.

*References:*
- [A401735](https://oeis.org/A401735)
-/

section

namespace OeisA401735

/--
The color $T(x,y)$. Each side length $i+1$ forbids at most one color. If every color
below $\min(x,y)$ is forbidden, the search returns $\min(x,y)$, which must be free.
-/
def color : ℕ → ℕ → ℕ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | x + 1, y + 1 =>
    let indices := List.range (min (x + 1) (y + 1))
    let forbidden := indices.filterMap fun i =>
      let c := color (x - i) (y + 1)
      if c == color (x + 1) (y - i) && c == color (x - i) (y - i) then some c else none
    indices.findIdx fun c => !(forbidden.contains c)
termination_by x y => x + y
decreasing_by all_goals omega

/-- At index $n=s(s+1)/2+x$, with $0 \le x \le s$, the sequence gives $T(x,s-x)$. -/
def a (n : ℕ) : ℕ :=
  let s := (Nat.sqrt (8 * n + 1) - 1) / 2
  let x := n - s * (s + 1) / 2
  color x (s - x)

/-- The negation of `eureka_oeis_401735`: settling the problem the other way. -/
theorem _root_.eureka_oeis_401735_false :
    ¬ (∀ (x y : ℕ) (h : y < x), color x y ≤ (Finset.range x).sup (fun k => color k k)) := by
  sorry
