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

/-! Eureka open problem `wiki-keithnumber`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/KeithNumber.lean` at 5f895c05f41b, theorem `keith_numbers_infinite`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Keith numbers

Defined by Mike Keith (1987) as *repfigit* numbers, an integer $N \ge b$ written in base $b \ge 2$
using $k \ge 2$ digits $d_0, \dots, d_{k-1}$ (most-significant digit first) is a base-$b$ Keith
integer when $N$ appears in the $k$-step Fibonacci-style recurrence initialized by $a_i = d_i$
($0 \le i < k$) and $a_m = \sum_{j=1}^k a_{m-j}$ ($m \ge k$). Base $2$ admits infinitely many Keith
integers (including $2^r$ for every $r \ge 1$). In base $10$ (`OEIS A007629`), Martin Klazar and
Florian Luca (2007, Theorem 1.2) proved the counting bound $\#\mathcal{K}(x) \ll x / \sqrt{\log x}$
for $x \ge 2$ (which extends to every fixed base $b \ge 4$ and shows natural density zero, though it
does not establish convergence of the reciprocal sum); whether infinitely many base-$10$ Keith
integers exist remains open.

*References:*
- [Wikipedia: Keith number](https://en.wikipedia.org/wiki/Keith_number)
- [OEIS A007629](https://oeis.org/A007629)
- M. Keith (1987), J. Recreational Math. **19**, no. 1, 41–42.
- M. Klazar and F. Luca (2007), J. Integer Seq. **10**, Article 07.2.2.
-/

section

namespace KeithNumber

/-- Advances the sliding $k$-term recurrence window by dropping its oldest entry and appending the
window sum. -/
def keithWindowStep (w : List ℕ) : List ℕ :=
  w.tail ++ [w.sum]

/-- Predicate asserting that $N \ge b$ in base $b \ge 2$ appears in the $k$-step recurrence seeded
by its base-$b$ digits (most-significant digit first). -/
def IsKeithNumberBase (b N : ℕ) : Prop :=
  2 ≤ b ∧ b ≤ N ∧
    ∃ m : ℕ, 1 ≤ m ∧ ((keithWindowStep^[m]) (Nat.digits b N).reverse).getLast? = some N

/-- Base-$10$ Keith integers (`OEIS A007629`), requiring $N \ge 10$ to exclude single-digit
integers. -/
abbrev IsKeithNumber : ℕ → Prop := IsKeithNumberBase 10

/--
Do infinitely many base-$10$ Keith integers exist ([OEIS A007629](https://oeis.org/A007629))?
-/
theorem _root_.eureka_wiki_keithnumber :
    {N : ℕ | IsKeithNumber N}.Infinite := by
  sorry
