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

/-! Eureka open problem `oeis-182510-conjecture2`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/182510.lean` at 5f895c05f41b, theorem `conjecture2`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Recurrence with bitwise XOR

The sequence is defined by $a(0) = 0$, $a(1) = 1$, and for $n \ge 0$,
$$a(n+2) = (a(n+1) \mathbin{\mathrm{XOR}} (n+2)) - a(n),$$
where $\mathrm{XOR}$ is the bitwise exclusive-or operator on integers.

*References:*
- [A182510](https://oeis.org/A182510)-/

section

namespace OeisA182510

/-- Defining recurrence for $a(n)$. -/
def a : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => Int.xor (a (n + 1)) (n + 2 : ℤ) - a n

/--
Conjecture: more positive terms than negative.

As $n \to \infty$, the count of positive terms is greater than the count of negative terms.

The requirement that $n$ is large enough is needed, since the claim fails for $n = 100$.
-/
theorem _root_.eureka_oeis_182510_conjecture2 :
    ∀ᶠ n in Filter.atTop,
      ((Finset.range n).filter (fun k => a k < 0)).card <
        ((Finset.range n).filter (fun k => 0 < a k)).card := by
  sorry
