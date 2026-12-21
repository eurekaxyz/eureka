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

/-! Eureka open problem `oeis-276457`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/276457.lean` at 5f895c05f41b, theorem `every_natural_occurs`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Counting decimal occurrences in earlier terms

Set $a(0)=0$. To obtain $a(n+1)$, concatenate the decimal numerals of the terms at
indices strictly below $n$. Count nonoverlapping occurrences of the numeral for $a(n)$
in this string from left to right. A match may cross a term boundary.

*References:*
- [A276457](https://oeis.org/A276457)
- [Official term table](https://oeis.org/A276457/b276457.txt)
-/

section

namespace OeisA276457

/-- Decimal digits in reading order, including a single digit for zero. -/
def decimal (n : ℕ) : List ℕ :=
  if n = 0 then [0] else (Nat.digits 10 n).reverse

/-- Count disjoint matches from the left. After a match, skip its remaining digits. -/
def countMatches (needle text : List ℕ) : ℕ :=
  if needle.isEmpty then 0 else scan text 0
where
  scan : List ℕ → ℕ → ℕ
    | [], _ => 0
    | _ :: ds, k + 1 => scan ds k
    | d :: ds, 0 =>
        if needle.isPrefixOf (d :: ds) then
          1 + scan ds needle.tail.length
        else scan ds 0

/-- The current term and the decimal digits of all strictly earlier terms. -/
structure State where
  current : ℕ
  history : List ℕ

/-- Count occurrences before appending the numeral for the current term. -/
def state : ℕ → State
  | 0 => ⟨0, []⟩
  | n + 1 =>
      let s := state n
      let digits := decimal s.current
      ⟨countMatches digits s.history, s.history ++ digits⟩

/-- The decimal occurrence sequence, indexed from $0$. -/
def a (n : ℕ) : ℕ := (state n).current

/--
"Question: will every natural number eventually appear in the sequence?"
— [A276457](https://oeis.org/A276457).
-/
theorem _root_.eureka_oeis_276457 :
    Function.Surjective a := by
  sorry
