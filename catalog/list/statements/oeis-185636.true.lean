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

/-! Eureka open problem `oeis-185636`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/185636.lean` at 5f895c05f41b, theorem `conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Number of $0 \le k < n$ such that $n + k$ and $n + k^2$ are both prime

The sequence $a(n)$ (for $n \ge 1$) counts the number of integers $k$ with $0 \le k < n$ such that
$n + k$ and $n + k^2$ are both prime:
$$a(n) = |\{0 \le k < n : n + k \text{ and } n + k^2 \text{ are both prime}\}|.$$

*References:*
- [A185636](https://oeis.org/A185636)
- Z.-W. Sun, "Conjectures on representations involving primes", in: M. Nathanson (ed.),
  Combinatorial and Additive Number Theory II: CANT, Springer Proc. in Math. & Stat.,
  Vol. 220, Springer, New York, 2017, pp. 279-310,
  [arXiv:1211.1588](https://arxiv.org/abs/1211.1588).
- Z.-W. Sun, "Problems on combinatorial properties of primes",
  [arXiv:1402.6641](https://arxiv.org/abs/1402.6641).
-/

section

namespace OeisA185636

/-- Number of integers $0 \le k < n$ such that $n + k$ and $n + k^2$ are both prime. -/
def a (n : ℕ) : ℕ :=
  ((Finset.range n).filter fun k => (n + k).Prime ∧ (n + k ^ 2).Prime).card

/--
Conjecture: $a(n) > 0$ for all $n > 1$.

Equivalently (by `forall_gt_one_pos_iff`), for each $n = 1, 2, 3, \ldots$ there is an integer $k$
among $0, \ldots, n$ such that $n + k$ and $n + k^2$ are both prime (Zhi-Wei Sun's 2017
USD 100 prize formulation).
-/
theorem _root_.eureka_oeis_185636 (n : ℕ) (hn : 1 < n) :
    0 < a n := by
  sorry
