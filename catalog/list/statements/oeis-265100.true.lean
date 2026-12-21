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

/-! Eureka open problem `oeis-265100`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/265100.lean` at 5f895c05f41b, theorem `vantieghem_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# $a(n) = 9 \cdot \mathrm{A005836}(n) + 5$

Let $b(1) = 0, b(2) = 1, b(3) = 3, b(4) = 4, b(5) = 9, \dots$ be the numbers whose base-3
expansion has no digit $2$ (A005836). The sequence is $a(n) = 9\,b(n) + 5$ for $n \ge 1$.

Write $C(n)$ for the $n$-th Catalan number. A block number is an $n$ with $3 \mid C(n)$ and
$3 \nmid C(n - 1)$. The entry studies the block numbers and the $n$ with $3 \mid C(n)$.

*References:*
- [A265100](https://oeis.org/A265100)
- [AK73] R. Alter and K. K. Kubota, "Prime and prime power divisibility of Catalan numbers",
  *J. Combin. Theory Ser. A* **15** (1973), 243–256,
  [doi:10.1016/0097-3165(73)90072-1](https://doi.org/10.1016/0097-3165%2873%2990072-1).
- [DS06] E. Deutsch and B. E. Sagan, "Congruences for Catalan and Motzkin numbers and related
  sequences", *J. Number Theory* **117** (2006), 191–215,
  [doi:10.1016/j.jnt.2005.06.005](https://doi.org/10.1016/j.jnt.2005.06.005),
  [arXiv:math/0407326](https://arxiv.org/abs/math/0407326).
- [Is15] R. Israel, "A000108(n) == 1 (mod 6)", Sequence Fans Mailing List, December 2015,
  [archived copy](https://web.archive.org/web/*/http://list.seqfan.eu/oldermail/seqfan/2015-December/015749.html).
- [Va15] E. Vantieghem, "A000108(n) == 1 (mod 6)", Sequence Fans Mailing List, November 2015,
  [archived copy](https://web.archive.org/web/*/http://list.seqfan.eu/oldermail/seqfan/2015-November/015629.html).
-/

section

namespace OeisA265100

/-- The $i$-th number, for $i \ge 1$, whose base-3 expansion has no digit $2$, so $b(1) = 0$
([A005836](https://oeis.org/A005836)). The base-3 digit of $m$ at position $k$ is
$\lfloor m / 3^k \rfloor \bmod 3$. -/
noncomputable def b (i : ℕ) : ℕ := Nat.nth (fun m => ∀ k : ℕ, m / 3 ^ k % 3 ≠ 2) (i - 1)

/-- $a(n) = 9\,b(n) + 5$ for $n \ge 1$. -/
noncomputable def a (n : ℕ) : ℕ := 9 * b n + 5

/-- Whether $m$ has no base-3 digit $2$ is decidable: the digits at positions $k > m$ vanish,
since $m < 3^k$. -/
instance : DecidablePred fun m : ℕ => ∀ k : ℕ, m / 3 ^ k % 3 ≠ 2 := fun m =>
  decidable_of_iff (∀ k < m + 1, m / 3 ^ k % 3 ≠ 2) <| by
    refine ⟨fun h k => ?_, fun h k _ => h k⟩
    by_cases hk : k < m + 1
    · exact h k hk
    · have hm : m < 3 ^ k := (show m < k by omega).trans (Nat.lt_pow_self (by norm_num))
      rw [Nat.div_eq_of_lt hm]
      decide

/-- "If n is an integer such that the congruences C(n) == 0 (mod 3) and C(n-1) =!= 0 (mod 3)
hold simultaneously, then we call n a "block number."" - L. Edson Jeffery, Dec 01 2015.

So $n$ is a block number if $3 \mid C(n)$ and $3 \nmid C(n - 1)$. The condition $n \ge 1$ only
excludes $n = 0$, which is not a block number since $C(0) = 1$. -/
def IsBlockNumber (n : ℕ) : Prop := 1 ≤ n ∧ catalan n % 3 = 0 ∧ catalan (n - 1) % 3 ≠ 0

/--
"Since C(n) is odd if and only if n = 2^m - 1, for some m, Emmanuel Vantieghem (see links)
stated the stronger conjecture that C(2^n-1) == 0 (mod 3), for all n>8."
- L. Edson Jeffery, Dec 01 2015.

See [Va15]. The bound is sharp: $C(2^8 - 1) \equiv 2 \pmod 3$. By Conjecture 5, the statement
says that $2^n - 1$ and $2^n$ both have a base-3 digit $2$ for $n > 8$. So it implies Erdős's
conjecture that $2^n$ has a base-3 digit $2$ for $n > 8$, which is `Arxiv.«2107.12475».CollatzLike`.
-/
theorem _root_.eureka_oeis_265100 :
    ∀ n > 8, catalan (2 ^ n - 1) % 3 = 0 := by
  sorry
