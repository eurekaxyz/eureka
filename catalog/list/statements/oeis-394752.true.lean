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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `oeis-394752`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/394752.lean` at 5f895c05f41b, theorem `largest_losing_pile`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Losing pile sizes in the octal game .404

A move removes one or three stones from a pile and splits the remainder into two
nonempty piles. The player who cannot move loses. The sequence lists the starting
pile sizes $n$ with Sprague–Grundy value $G(n)=0$, including the empty position.

*References:*
- [A394752](https://oeis.org/A394752)
- [Table of losing pile sizes](https://oeis.org/A394752/b394752.txt)
-/

section

namespace OeisA394752

/-- The least nonnegative integer absent from the list. If every smaller candidate
occurs, the length of the list itself must be missing. -/
def mex (values : List ℕ) : ℕ :=
  (List.range values.length).findIdx fun k => !(values.contains k)

/-- For a remainder $r$, pair $G(1),\ldots,G(r-1)$ with the reverse list.
The first $\lfloor r/2\rfloor$ pairs give each unordered split once. -/
def splitValues (earlier : List ℕ) (r : ℕ) : List ℕ :=
  let parts := earlier.tail.take (r - 1)
  List.zipWith (· ^^^ ·) (parts.take (r / 2)) parts.reverse

/-- The first $n$ values, starting with $G(0)$. Each step takes the minimum
excluded value over both legal removals. Remainders below two give no splits. -/
def grundyTable : ℕ → List ℕ
  | 0 => []
  | n + 1 =>
      let earlier := grundyTable n
      earlier ++ [mex (splitValues earlier (n - 1) ++ splitValues earlier (n - 3))]

theorem grundy_table_length (n : ℕ) : (grundyTable n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [grundyTable, ih]

/-- The Sprague–Grundy value of a single pile of $n$ stones. -/
def grundy (n : ℕ) : ℕ :=
  (grundyTable (n + 1))[n]'(by simp [grundy_table_length])

/-- The player to move loses from a pile of $n$ stones under optimal play. -/
def A (n : ℕ) : Prop := grundy n = 0

instance (n : ℕ) : Decidable (A n) := inferInstanceAs (Decidable (grundy n = 0))

/--
"Conjecture: a(7) = 286 is the largest P-position; equivalently, every n >= 287 is an
N-position (first player wins)."
– [A394752](https://oeis.org/A394752)
-/
theorem _root_.eureka_oeis_394752 :
    IsGreatest {n : ℕ | A n} 286 := by
  sorry
