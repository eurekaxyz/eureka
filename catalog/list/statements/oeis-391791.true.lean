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

/-! Eureka open problem `oeis-391791`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/391791.lean` at 5f895c05f41b, theorem `optimal_opening`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Optimal payout in the two-basket coin game

Start with two empty baskets and one coin of each value $1,\ldots,n$. Each turn selects
a basket independently and uniformly. The player then chooses a remaining coin to put
in that basket. After the last turn the player keeps the richer basket. For $n\ge 1$,
the optimal expected payout is $a(n)/2^{n-1}$.

*References:*
- [A391791](https://oeis.org/A391791)
-/

section

namespace OeisA391791

/-- Sum the optimal payouts over all future basket selections, with as many turns as coins.
For each possible selection, maximize over coins after learning the selected basket.
The selected basket is placed first in the recursive call. -/
def continuation : ℕ → List ℕ → ℕ → ℕ → ℕ
  | 0, _, x, y => max x y
  | r + 1, coins, x, y =>
      let best (chosen other : ℕ) :=
        (coins.map fun c => continuation r (coins.erase c) (chosen + c) other).foldl max 0
      best x y + best y x

/-- The total payout over $2^{n-1}$ continuations after opening with coin $c$.
The first selected basket can be fixed by symmetry. An unavailable coin scores zero. -/
def openingScore (n c : ℕ) : ℕ :=
  let coins := List.range' 1 n
  if c ∈ coins then continuation (n - 1) (coins.erase c) c 0 else 0

/-- The largest opening score, extended by zero for an empty game. -/
def a (n : ℕ) : ℕ := ((List.range' 1 n).map (openingScore n)).foldl max 0

/--
"Conjecture: For n>9 the optimal strategy is to put coin floor((n+3)/2) in the first basket."
— Ruediger Jehn, [A391791](https://oeis.org/A391791).
-/
theorem _root_.eureka_oeis_391791 (n : ℕ) (hn : 9 < n) :
    openingScore n ((n + 3) / 2) = a n := by
  sorry
