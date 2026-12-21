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

/-! Eureka open problem `oeis-399995`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/399995.lean` at 5f895c05f41b, theorem `five_and_nine_never_occur`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Weinstein's earlier-pair-counting sequence

Starting with $a(1)=0$, each term counts pairs of distinct earlier positions whose values
sum to the preceding term. Positions are counted separately even when their values agree.
We retain the official one-based indexing and extend the sequence by $a(0)=0$.

*References:*
- [A399995](https://oeis.org/A399995)
- [A397471](https://oeis.org/A397471)
- [Official term table](https://oeis.org/A399995/b399995.txt)
-/

section

namespace OeisA399995

/-- Count unordered pairs of distinct list positions whose values sum to the target. -/
def pairCount : List ℕ → ℕ → ℕ
  | [], _ => 0
  | x :: xs, target =>
      xs.countP (fun y => x + y == target) + pairCount xs target

/-- The first $n+1$ official terms, obtained by appending one pair count at each step. -/
def prefixValues : ℕ → List ℕ
  | 0 => [0]
  | n + 1 =>
      let xs := prefixValues n
      xs ++ [pairCount xs (xs.getLastD 0)]

/-- Weinstein's sequence with its official indexing and the extension $a(0)=0$. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => (prefixValues n).getLastD 0

/-- The negation of `eureka_oeis_399995`: settling the problem the other way. -/
theorem _root_.eureka_oeis_399995_false :
    ¬ ((∀ n : ℕ, 1 ≤ n → a n ≠ 5) ∧ (∀ n : ℕ, 1 ≤ n → a n ≠ 9)) := by
  sorry
