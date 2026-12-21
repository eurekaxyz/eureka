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

/-! Eureka open problem `oeis-217703`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/217703.lean` at 5f895c05f41b, theorem `conjecture_1`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Recurrence $a(n+1) = 2n(n+1)a(n) - n^4 a(n-1)$ and associated polynomials

The sequence $a(n)$ is defined by $a(0) = 1$, $a(1) = 0$, and
$a(n+1) = 2n(n+1)a(n) - n^4 a(n-1)$ for $n > 0$.
The associated polynomials $S_n(x) \in \mathbb{Z}[x]$ satisfy $S_0(x) = 1$, $S_1(x) = x$, and
$S_{n+1}(x) = (x + 2n(n+1)) S_n(x) - n^4 S_{n-1}(x)$ for $n > 0$.

*References:*
- [A217703](https://oeis.org/A217703)
- [Sun-Conjectures-ii-iii-](https://github.com/anshM123/Sun-Conjectures-ii-iii-)
  by *Ansh Mishra* and *Aryan Senthilkumar* (2026)
-/

section

namespace OeisA217703

/-- Sequence defined by $a(0)=1$, $a(1)=0$, and
$a(n+1) = 2n(n+1)a(n) - n^4 a(n-1)$ for $n > 0$. -/
def a : ℕ → ℤ
  | 0 => 1
  | 1 => 0
  | k + 2 =>
    let m : ℤ := k + 1
    (2 * m * (m + 1)) * a (k + 1) - (m ^ 4) * a k

/-- The polynomial $S_n(x)$ defined by $S_0(x) = 1$, $S_1(x) = x$, and
$S_{n+1}(x) = (x + 2n(n+1)) S_n(x) - n^4 S_{n-1}(x)$ for $n > 0$. -/
noncomputable def polyS : ℕ → Polynomial ℤ
  | 0 => 1
  | 1 => Polynomial.X
  | k + 2 =>
    let m : ℤ := k + 1
    (Polynomial.X + Polynomial.C (2 * m * (m + 1))) * polyS (k + 1) -
      Polynomial.C (m ^ 4) * polyS k

/--
Conjecture, (i): $S_n(x)$ is irreducible over the field of rational numbers
for every $n = 1, 2, 3, \dots$
- _Zhi-Wei Sun_, Mar 20 2013
-/
theorem _root_.eureka_oeis_217703 (n : ℕ) (hn : 1 ≤ n) :
    Irreducible (Polynomial.map (Int.castRingHom ℚ) (polyS n)) := by
  sorry
