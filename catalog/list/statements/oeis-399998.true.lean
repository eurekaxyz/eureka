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

/-! Eureka open problem `oeis-399998`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/399998.lean` at 5f895c05f41b, theorem `total_and_asymptotic`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Cestnik's nested recurrence

The recurrence starts at $a(0)=0$ and sets
$a(n+1)=a(n-a(a(n))^2)+1$. Each new term is one more than an earlier term.
The references form a rooted tree in which the value of a term is its depth.

*References:*
- [A399998](https://oeis.org/A399998)
- [Official term table](https://oeis.org/A399998/b399998.txt)
-/

section

namespace OeisA399998

/-- Compute the next term only when both lookups and the nonnegative index are valid. -/
def nextTerm (xs : List ℕ) : Option ℕ := do
  let current ← xs.getLast?
  let inner ← xs[current]?
  let n := xs.length - 1
  if inner ^ 2 ≤ n then
    let earlier ← xs[n - inner ^ 2]?
    return earlier + 1
  else
    none

/-- Append one term when the recurrence's lookup conditions are satisfied. -/
def extend (xs : List ℕ) : Option (List ℕ) :=
  (nextTerm xs).map fun value => xs ++ [value]

/-- The prefix at index $n$, or `none` if a required transition fails. -/
def prefixValues : ℕ → Option (List ℕ)
  | 0 => some [0]
  | n + 1 => (prefixValues n).bind extend

/-- The official zero-based term, provided every transition through this index succeeds. -/
def a (n : ℕ) : Option ℕ := (prefixValues n).bind List.getLast?

/--
"a(n) ~ 2^(1/4)*n^(1/2) (conjectured)."
— [A399998](https://oeis.org/A399998).

The recurrence is defined for every $n\ge0$, with $a(n)\sim2^{1/4}\sqrt n$.
-/
theorem _root_.eureka_oeis_399998 :
    ∃ f : ℕ → ℕ, (∀ n, a n = some (f n)) ∧
      Asymptotics.IsEquivalent Filter.atTop (fun n => (f n : ℝ))
        (fun n => (2 : ℝ) ^ (1 / 4 : ℝ) * Real.sqrt n) := by
  sorry
