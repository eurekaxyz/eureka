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

/-! Eureka open problem `oeis-268755`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/268755.lean` at 5f895c05f41b, theorem `consecutive_pairs`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The working set sequence

Start with $a(1)=0$. If $a(n)$ has appeared before, let $m<n$ be its most recent previous
index. Then $a(n+1)$ counts the distinct values among $a(m),\ldots,a(n)$. A first occurrence
gives $a(n+1)=0$. We extend the sequence by $a(0)=0$.

*References:*
- [A268755](https://oeis.org/A268755)
- [A181391](https://oeis.org/A181391) gives the original Van Eck sequence.
-/

section

namespace OeisA268755

/-- The current term and the earlier terms in reverse chronological order. -/
structure State where
  current : ℕ
  earlier : List ℕ

/-- Stop at the most recent match. Its value is already counted by including `current`. -/
def nextTerm (current : ℕ) (earlier : List ℕ) : ℕ :=
  if current ∈ earlier then
    (current :: earlier.takeWhile (· != current)).toFinset.card
  else 0

/-- The state at the official index $n+1$. -/
def state : ℕ → State
  | 0 => ⟨0, []⟩
  | n + 1 =>
      let s := state n
      ⟨nextTerm s.current s.earlier, s.current :: s.earlier⟩

/-- The working set sequence, indexed from $1$ and extended by $a(0)=0$. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => (state n).current

/--
"Conjecture: every pair of nonnegative integers (x,y) other than (1,1) appear as consecutive
entries (a(i) = x, a(i+1) = y, for some i)."
— László Kozma, August 9, 2016, [A268755](https://oeis.org/A268755).
-/
theorem _root_.eureka_oeis_268755 :
    ∀ x y : ℕ, (x, y) ≠ (1, 1) → ∃ i ≥ 1, a i = x ∧ a (i + 1) = y := by
  sorry
