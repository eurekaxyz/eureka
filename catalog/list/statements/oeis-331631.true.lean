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

/-! Eureka open problem `oeis-331631`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/331631.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Tripling until the seed's digits reappear

Starting with the least positive integer not used previously, repeatedly triple it and stop the
block at the first positive power whose decimal expansion contains the seed's digits. Then repeat
from the new least missing positive integer.

*References:*
- [A331631](https://oeis.org/A331631)
-/

section

namespace OeisA331631

/-- The decimal digits of `seed` occur contiguously in the decimal digits of `value`. -/
def ContainsSeed (seed value : ℕ) : Prop :=
  (Nat.digits 10 seed).IsInfix (Nat.digits 10 value)

/-- `exponent` is the first positive tripling exponent whose value contains the seed. -/
def StopsAt (seed exponent : ℕ) : Prop :=
  0 < exponent ∧
    ContainsSeed seed (seed * 3 ^ exponent) ∧
    ∀ j, 0 < j → j < exponent → ¬ContainsSeed seed (seed * 3 ^ j)

/-- The complete block through its first successful positive tripling exponent. -/
def blockValues (seed exponent : ℕ) : List ℕ :=
  (List.range (exponent + 1)).map fun j ↦ seed * 3 ^ j

/-- `value` is positive and has not occurred before index `start`. -/
def MissingBefore (a : ℕ → ℕ) (start value : ℕ) : Prop :=
  0 < value ∧ ∀ i < start, a i ≠ value

/-- `seed` is the least positive value missing before a block boundary. -/
def LeastMissingBefore (a : ℕ → ℕ) (start seed : ℕ) : Prop :=
  MissingBefore a start seed ∧
    ∀ value, MissingBefore a start value → seed ≤ value

/--
A total sequence follows the construction when explicit consecutive block boundaries and finite
first-stopping exponents witness every block.
-/
def FollowsRule (a : ℕ → ℕ) : Prop :=
  ∃ boundary stop : ℕ → ℕ,
    boundary 0 = 0 ∧
    ∀ blockIndex,
      let start := boundary blockIndex
      let seed := a start
      LeastMissingBefore a start seed ∧
        StopsAt seed (stop blockIndex) ∧
        (∀ j ≤ stop blockIndex, a (start + j) = seed * 3 ^ j) ∧
        boundary (blockIndex + 1) = start + stop blockIndex + 1

/-- `seed` is the least positive value absent from the finite history. -/
def LeastMissing (history : List ℕ) (seed : ℕ) : Prop :=
  0 < seed ∧ seed ∉ history ∧
    ∀ smaller ∈ Finset.Ico 1 seed, smaller ∈ history

/-- A finite history made by appending complete source-valid blocks. -/
inductive ValidBlockPrefix : List ℕ → Prop
  | nil : ValidBlockPrefix []
  | append {history : List ℕ} {seed exponent : ℕ}
      (valid : ValidBlockPrefix history)
      (least : LeastMissing history seed)
      (stops : StopsAt seed exponent) :
      ValidBlockPrefix (history ++ blockValues seed exponent)

/--
A value occurs at the official OEIS index $n\geq 1$ in a finite valid prefix.
The total sequences in `FollowsRule` use index $n-1$ for the same term.
-/
def TermAt (n value : ℕ) : Prop :=
  0 < n ∧ ∃ xs, ValidBlockPrefix xs ∧ xs[n - 1]? = some value

private def initialBlocks : List ℕ :=
  [1, 3, 9, 27, 81, 2, 6, 18, 54, 162, 4, 12, 36, 108, 324, 5, 15]

/--
[OEIS A331631](https://oeis.org/A331631) states:
The sequence is conjectured to be a permutation of the positive integers
(see the Crossrefs section).
-/
theorem _root_.eureka_oeis_331631 :
    ∃ a : ℕ → ℕ, FollowsRule a ∧ Function.Injective a ∧
      ∀ k > 0, ∃ n, a n = k := by
  sorry
