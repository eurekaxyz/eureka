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

/-! Eureka open problem `oeis-402155`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/402155.lean` at 5f895c05f41b, theorem `opposite_landing_counts`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Landing points of walks guided by turning arrows

Every lattice point above the horizontal axis starts with an arrow pointing south.
Each walker starts at $(0,1)$, follows each arrow one step and then turns it $90^\circ$
counterclockwise. A walker stops at the first point $(x,0)$ it reaches. The next walker
inherits the resulting arrows. The term $a(n)$ is the landing coordinate $x$ of walker $n$,
starting with $n=1$.

*References:*
- [A402155](https://oeis.org/A402155)
- Alper Ferudun, [Notes, proofs and sources](https://oeis.org/A402155/a402155.txt)
-/

section

namespace OeisA402155

/-- A horizontal coordinate and a nonnegative height. -/
abbrev Site := ℤ × ℕ

/-- From an interior site, follow the arrow after the given number of earlier departures.
The directions cycle through south, east, north and west. -/
def move (p : Site) (departures : ℕ) : Site :=
  match departures % 4 with
  | 0 => (p.1, p.2 - 1)
  | 1 => (p.1 + 1, p.2)
  | 2 => (p.1, p.2 + 1)
  | _ => (p.1 - 1, p.2)

/-- Simulate the remaining walkers with a shared step budget and departure history.
Only a step onto the axis completes a walk. An exhausted budget gives no result. -/
def simulate : ℕ → ℕ → Site → List Site → Option (List ℤ)
  | _, 0, _, _ => some []
  | 0, _, _, _ => none
  | fuel + 1, n + 1, p, history =>
      let q := move p (history.count p)
      if q.2 = 0 then
        (simulate fuel n (0, 1) (p :: history)).map fun xs => q.1 :: xs
      else
        simulate fuel (n + 1) q (p :: history)

/-- The first $N$ landings. Ferudun's cumulative step bound in the notes is at most $2N^2$. -/
def landings (N : ℕ) : Option (List ℤ) := simulate (2 * N ^ 2) N (0, 1) []

/-- The final coordinate of walker $n$ if the simulation completes. There is no walker zero. -/
def a (n : ℕ) : Option ℤ := (landings n).bind List.getLast?

/--
"(1) c(N,m) and c(N,-m) never differ by more than 1"
— Alper Ferudun, [A402155](https://oeis.org/A402155), conjectures on the counts.

Here $c(N,m)$ counts walkers among the first $N$ whose landing coordinate is $m$.
-/
theorem _root_.eureka_oeis_402155 (N : ℕ) (m : ℤ) :
    ∃ xs : List ℤ, landings N = some xs ∧
      |(xs.count m : ℤ) - (xs.count (-m) : ℤ)| ≤ 1 := by
  sorry
