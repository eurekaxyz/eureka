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

/-! Eureka open problem `green-67-small-prime-linear`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/67.lean` at 5f895c05f41b, theorem `green_67.variants.small_prime_linear`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ben Green's Open Problem 67

For $k \ge 2$ and a prime $p$ with $k < p < 2k$, how many $k$-th powers suffice to represent every
polynomial $f \in \mathbb{F}_p[T]$ of sufficiently large degree $d$ as $\sum_{i=1}^s a_i^k$
with $\deg a_i \le \lceil d / k \rceil$?

*Degree convention:* If Green's printed bound $\deg a_i \le d/k$ were read literally as
$\lfloor d / k \rfloor$, then every summand $a_i^k$ would have degree at most
$k \lfloor d / k \rfloor < d$ whenever $k \nmid d$, so no sum of $k$-th powers could represent a
polynomial of degree $d$ in that case. Liu and Wooley [LW10, pp. 2–3] (see also [Sa, Problem 1.1])
explicitly use the ceiling $\lceil d / k \rceil$ in this characteristic range.

*References:*
- [Gr26] [Ben Green's Open Problem 67](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.67)
- [LW10] Y.-R. Liu and T. D. Wooley,
  [Waring's problem in function fields](https://doi.org/10.1515/crelle.2010.001),
  pp. 2–3 and Theorem 1.1.
- [Sa] W. Sawin,
  [The asymptotic in Waring's problem over function fields via a singular locus in the circle method](https://arxiv.org/abs/2412.14053),
  Problem 1.1, Theorem 1.2, and Lemma 3.11.
- [HL] M. Hase-Liu,
  [The asymptotic in Waring's problem over function fields beyond twice the degree](https://arxiv.org/abs/2609.11888),
  Theorem 1.
-/

section

open Polynomial
open scoped Pointwise

namespace Green67

/-- A representation by $s$ powers whose roots have degree at most $e$. -/
def Represents {F : Type*} [Field F] (k s e : ℕ) (f : Polynomial F) : Prop :=
  ∃ a : Fin s → Polynomial F, (∀ i, (a i).natDegree ≤ e) ∧ (∑ i, (a i) ^ k) = f

/-- Every polynomial of sufficiently large degree $d$ has a representation by $s$ powers
with root degrees at most $\lceil d/k\rceil$. For positive $k$, zero roots allow padding. -/
def IsStrictBasis (F : Type*) [Field F] (k s : ℕ) : Prop :=
  ∃ D : ℕ, ∀ f : Polynomial F, D ≤ f.natDegree →
    Represents k s ((f.natDegree + k - 1) / k) f

/-- Does a uniform linear bound hold over the prime field for every $k<p<2k$?
This open strengthening isolates Green's original prime window [Gr26, Problem 67]. -/
theorem _root_.eureka_green_67_small_prime_linear :
    ∃ C > (0 : ℕ), ∀ k : ℕ, 2 ≤ k → ∀ (p : ℕ) [Fact p.Prime],
      k < p → p < 2 * k → IsStrictBasis (ZMod p) k (C * k) := by
  sorry
