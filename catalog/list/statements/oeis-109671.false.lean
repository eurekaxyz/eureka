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

/-! Eureka open problem `oeis-109671`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/109671.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjectures associated with A109671

$a(1)=1$; thereafter, $a(2n)=a(n)$, $a(2n+1)$ is the smallest positive number
such that $|a(2n+1)-a(2n-1)|=a(n)$.
Conjecture: Does the sequence contain every positive integer?

*References:*
- [A109671](https://oeis.org/A109671)
-/

section

namespace OeisA109671

/--
The primary defining sequence `a`.
$a(1)=1$; thereafter, $a(2n)=a(n)$, $a(2n+1)$ is the smallest positive number
such that $|a(2n+1)-a(2n-1)|=a(n)$.
-/
def a (n : ℕ) : ℕ :=
  if n = 0 then 0
  else if n = 1 then 1
  else if n % 2 = 0 then
    a (n / 2)
  else
    let k := (n - 1) / 2
    let aPrevOdd := a (n - 2)
    let aMid := a k
    if aPrevOdd > aMid then
      aPrevOdd - aMid
    else
      aPrevOdd + aMid
termination_by n

/-- The negation of `eureka_oeis_109671`: settling the problem the other way. -/
theorem _root_.eureka_oeis_109671_false :
    ¬ (∀ m : ℕ, 0 < m → ∃ n : ℕ, 0 < n ∧ a n = m) := by
  sorry
