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

/-! Eureka open problem `arxiv-math-9812089-higherordercarmichael-infinite-carmichaeloforder`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/math.9812089/HigherOrderCarmichael.lean` at 5f895c05f41b, theorem `infinite_carmichaelOfOrder`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Higher-order Carmichael numbers

Howe defines a *Carmichael number of order $m$* to be a positive composite integer $n$ such
that $x \mapsto x^n$ defines an endomorphism of every $\mathbb{Z}/n\mathbb{Z}$-algebra that can
be generated as a $\mathbb{Z}/n\mathbb{Z}$-module by $m$ elements. The Carmichael numbers of
order $1$ are the usual Carmichael numbers. Howe's Theorem 1 generalises Korselt's criterion:
a composite $n$ is a Carmichael number of order $m$ if and only if $n$ is squarefree and, for
every prime $p \mid n$ and every $1 \le r \le m$, there is an $i \ge 0$ with
$n \equiv p^i \pmod{p^r - 1}$. We take this criterion as the definition.

Howe calls a squarefree composite $n$ a *rigid* Carmichael number of order $m$ if
$n \equiv 1 \pmod{p^r - 1}$ for every prime $p \mid n$ and every $1 \le r \le m$. In §6 he
proves that a positive composite $n$ is rigid if and only if $x \mapsto x^n$ is the identity on
every finite étale $\mathbb{Z}/n\mathbb{Z}$-algebra that can be generated as a module by $m$
elements.

For $m = 2$ the criterion reads: $n$ is squarefree and composite, and $n \equiv 1$ or
$n \equiv p \pmod{p^2 - 1}$ for every prime $p \mid n$. The congruences alone do not suffice:
$9$ satisfies them for its only prime divisor $3$ but is not squarefree, and every prime
satisfies them. The smallest Carmichael number of order $2$ is
$443372888629441 = 17 \cdot 31 \cdot 41 \cdot 43 \cdot 89 \cdot 97 \cdot 167 \cdot 331$, which
is rigid; the list of those below $10^{30}$ is complete (A175531).

*References:*
- [arxiv/math.9812089](https://arxiv.org/abs/math/9812089)
  **Higher-order Carmichael numbers** by *Everett W. Howe* (preprint, 1998)
- [Howe00] E. W. Howe, "Higher-order Carmichael numbers,"
  [*Math. Comp.* **69** (2000), 1711–1719](https://doi.org/10.1090/S0025-5718-00-01225-4).
  The published version; theorem and section numbers and quotations in this file refer to it.
- [A175531](https://oeis.org/A175531)
-/

section

namespace Arxiv.«math.9812089»

/-- $n$ is a Carmichael number of order $m$, by Howe's criterion: $n$ is squarefree and
composite, and for every prime $p \mid n$ and every $1 \le r \le m$ there is an $i$ with
$n \equiv p^i \pmod{p^r - 1}$. -/
def IsCarmichaelOfOrder (m n : ℕ) : Prop :=
  Squarefree n ∧ 1 < n ∧ ¬ n.Prime ∧
    ∀ p ∈ n.primeFactors, ∀ r ∈ Finset.Icc 1 m, ∃ i, n ≡ p ^ i [MOD p ^ r - 1]

/-- $n$ is a rigid Carmichael number of order $m$: $n$ is squarefree and composite, and
$n \equiv 1 \pmod{p^r - 1}$ for every prime $p \mid n$ and every $1 \le r \le m$. -/
def IsRigidCarmichaelOfOrder (m n : ℕ) : Prop :=
  Squarefree n ∧ 1 < n ∧ ¬ n.Prime ∧
    ∀ p ∈ n.primeFactors, ∀ r ∈ Finset.Icc 1 m, n ≡ 1 [MOD p ^ r - 1]

/--
"Theorem 1 allows us to formulate a heuristic argument (based on an argument of Erdős for the
usual Carmichael numbers, and similar to an argument of Pomerance for the Baillie-PSW
pseudoprimes) that indicates that for every $m$ there should be infinitely many Carmichael
numbers of order $m$." - [Howe00], §1, with citation markers removed

"We would like to replace the heuristic arguments of this paper with actual proofs, but that
seems to be difficult; we have been unable to adapt the argument of Alford, Granville, and
Pomerance for the infinitude of the usual Carmichael numbers to the case of higher-order
Carmichael numbers." - [Howe00], §1, p. 1712, with the citation marker removed

The Carmichael numbers of order $1$ are the usual Carmichael numbers, whose infinitude is the
theorem of Alford, Granville and Pomerance (1994); hence $m \ge 2$ here. Their proof takes primes
$p = dk + 1$ with $d \mid L$ and one common cofactor $k$, so that $p - 1 \mid kL$, rather than
$p = d + 1$ with $d \mid L$; it constrains only the one shift $p - 1$. For $m \ge 2$ the
shifts $p^r - 1$ with $r \ge 2$ must be controlled as well, which is where Howe could not adapt
their argument.
-/
theorem _root_.eureka_arxiv_math_9812089_higherordercarmichael_infinite_carmichaeloforder (m : ℕ) (hm : 2 ≤ m) :
    {n | IsCarmichaelOfOrder m n}.Infinite := by
  sorry
