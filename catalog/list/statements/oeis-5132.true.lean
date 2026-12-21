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

/-! Eureka open problem `oeis-5132`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/5132.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Recamán's sequence

Start with $a(0)=0$. At step $n>0$, subtract $n$ from the preceding term when the result is
nonnegative and has not appeared earlier; otherwise add $n$.

*References:*
- [OEIS A005132](https://oeis.org/A005132)
-/

section

namespace OeisA5132

/--
Choose the next Recamán value from a finite history and a step size: use the positive unseen
subtraction candidate when possible, and the addition candidate otherwise.
-/
def nextTerm (previous : List ℕ) (step : ℕ) : ℕ :=
  let current := previous.getLastD 0
  if step < current ∧ current - step ∉ previous then current - step else current + step

/-- The complete list $[a(0),\ldots,a(n)]$ of Recamán values through index $n$. -/
def sequencePrefix : ℕ → List ℕ
  | 0 => [0]
  | n + 1 =>
      let previous := sequencePrefix n
      previous ++ [nextTerm previous (n + 1)]

/-- Recamán's sequence value at index $n$, read from the end of its complete finite prefix. -/
def a (n : ℕ) : ℕ :=
  (sequencePrefix n).getLastD 0

/--
“I conjecture that every number eventually appears” — N. J. A. Sloane,
[OEIS A005132](https://oeis.org/A005132).

Sloane later added that he was no longer sure every number appears. The coverage question remains
open and is formalized here as surjectivity onto the natural numbers.
-/
theorem _root_.eureka_oeis_5132 :
    Function.Surjective a := by
  sorry
