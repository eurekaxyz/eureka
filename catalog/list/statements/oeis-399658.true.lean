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

/-! Eureka open problem `oeis-399658`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/399658.lean` at 5f895c05f41b, theorem `return_time_lower_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Return times for a walk with jumps determined by visit counts

The walk starts at $0$. On its $j$th visit to $x\in\mathbb Z$ it jumps to $x-j$ if $x>0$
and to $x+j$ otherwise. The starting position is the first visit to $0$. Each subsequent
landing on $0$ is a return. The term $a(n)$ counts jumps through the $n$th return.

*References:*
- [A399658](https://oeis.org/A399658)
- Alper Ferudun, [Proofs of the return-time bounds](https://oeis.org/A399658/a399658.txt).
-/

section

namespace OeisA399658

/-- The current position and all positions strictly before it, most recent first. -/
structure State where
  position : ℤ
  earlier : List ℤ

/-- The visit number includes the current visit. A jump from zero goes right. -/
def step (s : State) : State :=
  let x := s.position
  let j : ℤ := (s.earlier.count x : ℤ) + 1
  ⟨if 0 < x then x - j else x + j, x :: s.earlier⟩

/-- The walk after the indicated number of jumps. -/
def state : ℕ → State
  | 0 => ⟨0, []⟩
  | t + 1 => step (state t)

/-- Times at zero through the given bound, including the initial time $0$. -/
def zeroTimes (bound : ℕ) : List ℕ :=
  (List.range (bound + 1)).filter fun t => (state t).position == 0

/-- The $n$th return time, or `none` if it exceeds Ferudun's bound $n(n+1)$.
Index $0$ gives the initial time. -/
def a (n : ℕ) : Option ℕ :=
  (zeroTimes (n * (n + 1)))[n]?

/--
"Conjecture: a(n) >= n^2 - 5*n (verified for n <= 100000)."
— Alper Ferudun, [A399658](https://oeis.org/A399658).

For each $n\ge 1$, the return time $t$ exists within the proved search bound
and satisfies $t+5n\ge n^2$.
-/
theorem _root_.eureka_oeis_399658 :
    ∀ n : ℕ, 1 ≤ n → ∃ t : ℕ, a n = some t ∧ n ^ 2 ≤ t + 5 * n := by
  sorry
