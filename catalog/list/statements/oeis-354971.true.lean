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

/-! Eureka open problem `oeis-354971`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/354971.lean` at 5f895c05f41b, theorem `longest_run`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Tolunsky's occurrence-counting sequence

Begin with $a(1)=1$ and $a(2)=0$. For $n\ge 2$, look back $a(n)$ places from the current
term. The next term counts the occurrences of $a(n-a(n))$ among $a(1),\ldots,a(n)$.
We extend the sequence by $a(0)=0$.

*References:*
- [A354971](https://oeis.org/A354971)
- [Official term table](https://oeis.org/A354971/b354971.txt)
-/

section

namespace OeisA354971

/-- The current term gives a valid index in the reversed prefix starting with that term. -/
structure State where
  current : ℕ
  earlier : List ℕ
  valid : current < (current :: earlier).length

/-- Count all matches in the prefix. The count is a valid index in the extended prefix. -/
def step (s : State) : State :=
  let xs := s.current :: s.earlier
  let value := xs[s.current]'(s.valid)
  ⟨xs.count value, xs, Nat.lt_succ_of_le (List.count_le_length (l := xs) (a := value))⟩

/-- The state at index $n+2$, starting from the two prescribed terms. -/
def state : ℕ → State
  | 0 => ⟨0, [1], by decide⟩
  | n + 1 => step (state n)

/-- The one-based sequence, with $a(0)=0$ outside the recurrence. -/
def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => (state n).current

/-- Some block of $r$ consecutive official terms has a single value. -/
def HasRun (r : ℕ) : Prop :=
  ∃ i ≥ 1, ∀ k < r, a (i + k) = a i

/--
"Conjecture: The longest run of same, consecutive a(n) is 4 terms."
— [A354971](https://oeis.org/A354971).
-/
theorem _root_.eureka_oeis_354971 :
    HasRun 4 ∧ ¬HasRun 5 := by
  sorry
