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

/-! Eureka open problem `oeis-402556`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/402556.lean` at 5f895c05f41b, theorem `infinitely_many_solution_sums`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Solution sums in the Sum and Product puzzle with lower bound three

Alice chooses two integers $3 \le x \le y$, tells Sam their sum and Polly their product.
Sam says "I know you don't know the numbers." Polly replies "That was true, but now I do."
Sam replies "Now I do too." The sequence lists the sums consistent with this dialogue.

*References:*
- [A402556](https://oeis.org/A402556)
-/

section

namespace OeisA402556

/-- The smaller part of each unordered decomposition of $s$ into two parts at least three. -/
def sumParts (s : ℕ) : List ℕ := List.range' 3 (s / 2 - 2)

/-- For $3 \le x \le y$, does $xy$ have a different factor pair whose sum passes
`accept`? Try moving a factor of two first, then search all possible smaller divisors. -/
def hasAlternative (x y : ℕ) (accept : ℕ → Bool) : Bool :=
  let p := x * y
  let check (d : ℕ) :=
    decide (3 ≤ d) && decide (d * d ≤ p) && d != x && p % d == 0 && accept (d + p / d)
  check (x / 2) || check (min (y / 2) (2 * x)) ||
    (List.range' 3 (p.sqrt - 2)).reverse.any check

/-- Sam can tell that Polly is initially unable to identify the pair. -/
def phaseOne (s : ℕ) : Bool :=
  decide (6 ≤ s) && (sumParts s).all fun x => hasAlternative x (s - x) (fun _ => true)

/-- The smaller parts still possible after Polly announces that she now knows the pair.
Every other factor pair of the product must fail Sam's first test. -/
def survivors (s : ℕ) : List ℕ :=
  if phaseOne s then
    (sumParts s).filter fun x => !(hasAlternative x (s - x) phaseOne)
  else []

/-- Sam can now identify a unique pair with sum $s$. -/
def A (s : ℕ) : Prop := (survivors s).length = 1

instance (s : ℕ) : Decidable (A s) := inferInstanceAs (Decidable ((survivors s).length = 1))

/--
"The set of solutions is infinite." — First conjecture in [A402556](https://oeis.org/A402556).

Sam's final statement makes each solution unique for its sum.
-/
theorem _root_.eureka_oeis_402556 :
    {s : ℕ | A s}.Infinite := by
  sorry
