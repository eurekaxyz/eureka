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

/-! Eureka open problem `oeis-196698-conjecture-2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/196698.lean` at 5f895c05f41b, theorem `conjecture_2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Primes of the form $3^n \pm 3^k \pm 1$

Number of primes of the form $3^n \pm 3^k \pm 1$ with $0 \le k < n$.

*References:*
- [A196698](https://oeis.org/A196698)
-/

section

namespace OeisA196698

/-- Number of primes of the form $3^n \pm 3^k \pm 1$ with $0 \le k < n$. -/
def a (n : ℕ) : ℕ :=
  let p3n := 3 ^ n
  (Finset.range n).biUnion (fun k =>
    let p3k := 3 ^ k
    { p3n + p3k + 1,
      p3n + p3k - 1,
      p3n - p3k + 1,
      p3n - p3k - 1 }
  )
  |>.filter Nat.Prime
  |>.card

/--
"I conjecture the contrary: infinitely many elements of this sequence are equal to $0$."
- _Charles R Greathouse IV_, Nov 21 2011
-/
theorem _root_.eureka_oeis_196698_conjecture_2 :
    Set.Infinite {n : ℕ | a n = 0} := by
  sorry
