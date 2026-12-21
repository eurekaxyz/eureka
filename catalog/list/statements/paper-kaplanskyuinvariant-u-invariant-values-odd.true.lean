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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `paper-kaplanskyuinvariant-u-invariant-values-odd`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/KaplanskyUInvariant.lean` at 5f895c05f41b, theorem `u_invariant_values.variants.odd`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Kaplansky's problem on the values of the $u$-invariant

The $u$-invariant $u(F)$ of a field $F$ is the largest dimension of an anisotropic quadratic form
over $F$, or $\infty$ if there is no largest one; that is, $u(F) = n$ exactly when
`IsGreatest (QuadraticForm.anisotropicDims F) n`. Following [Kaplansky1953] and
[MerkurjevParimala2025, §5.1], all fields are of characteristic not $2$.

Kaplansky introduced the invariant (his $C(F)$) in [Kaplansky1953, p. 201], proved that $u(F) \ne 3$
(his Theorem 2), observed that every power of $2$ occurs (his Theorem 3 gives
$u(F((t))) = 2u(F)$), and conjectured that $u(F)$ is a power of $2$ whenever it is finite
[Kaplansky1953, p. 202]. It is classical that $u(F) \notin \{3, 5, 7\}$
[Lam2005, Proposition XI.6.8], [EKM2008, Corollary 36.4]. Merkurjev disproved Kaplansky's
conjecture with a field of $u$-invariant $6$ [Merkurjev1989] and then showed that every positive
even integer is a $u$-invariant [Merkurjev1991]. Izhboldin constructed a field of $u$-invariant
$9$ [Izhboldin2001], and Vishik fields of $u$-invariant $2^r + 1$ for every $r \ge 3$
[Vishik2009]. A 2026 preprint of Karpenko constructs fields of $u$-invariant $n$ for every $n$
that is neither of the form $2^r - 1$ nor of the form $2^r - 3$ [Karpenko2026]; as of September
2026 it is not yet peer-reviewed.

The problem (`u_invariant_values`) is to determine which integers are $u$-invariants of fields.
The survey [MerkurjevParimala2025, §5.1] records the expectation that every odd integer $\ge 9$
is a $u$-invariant (`u_invariant_values.variants.odd`). Given the results above, the problem is
open exactly for the integers $2^r - 1$ and $2^r - 3$ with $r \ge 4$, the smallest of which are
$13$ and $15$.

*References:*
- [Kaplansky1953] I. Kaplansky, *Quadratic forms*, J. Math. Soc. Japan 5 (1953), 200–207,
  [doi:10.2969/jmsj/00520200](https://doi.org/10.2969/jmsj/00520200).
- [Lam2005] T. Y. Lam, *Introduction to quadratic forms over fields*, Grad. Stud. Math. 67,
  Amer. Math. Soc., 2005, [doi:10.1090/gsm/067](https://doi.org/10.1090/gsm/067).
- [EKM2008] R. Elman, N. Karpenko, A. Merkurjev, *The algebraic and geometric theory of quadratic
  forms*, Amer. Math. Soc. Colloq. Publ. 56, Amer. Math. Soc., 2008,
  [doi:10.1090/coll/056](https://doi.org/10.1090/coll/056).
- [Merkurjev1989] A. S. Merkurjev, *Kaplansky's conjecture in the theory of quadratic forms*
  (Russian), Zap. Nauchn. Sem. LOMI 175 (1989), 75–89; English transl. J. Soviet Math. 57
  (1991), no. 6, 3489–3497, [doi:10.1007/BF01100118](https://doi.org/10.1007/BF01100118).
- [Merkurjev1991] A. S. Merkurjev, *Simple algebras and quadratic forms* (Russian), Izv. Akad.
  Nauk SSSR Ser. Mat. 55 (1991), no. 1, 218–224; English transl. Math. USSR-Izv. 38 (1992),
  no. 1, 215–221,
  [doi:10.1070/IM1992v038n01ABEH002195](https://doi.org/10.1070/IM1992v038n01ABEH002195).
- [Izhboldin2001] O. T. Izhboldin, *Fields of $u$-invariant $9$*, Ann. of Math. (2) 154 (2001),
  no. 3, 529–587, [doi:10.2307/3062141](https://doi.org/10.2307/3062141).
- [Vishik2009] A. Vishik, *Fields of $u$-invariant $2^r + 1$*, pp. 661–685 in Algebra,
  arithmetic, and geometry: in honor of Yu. I. Manin, Vol. II, Progr. Math. 270, Birkhäuser,
  2009, [doi:10.1007/978-0-8176-4747-6_22](https://doi.org/10.1007/978-0-8176-4747-6_22).
- [Karpenko2026] N. A. Karpenko, *Fields of any $u$-invariant but a 2-power minus 1 or 3*,
  preprint, 5 August 2026,
  [author's web page](https://sites.ualberta.ca/~karpenko/publ/u1or3-02.pdf).
- [MerkurjevParimala2025] A. Merkurjev, R. Parimala, *Quadratic forms beyond arithmetic*, Notices
  Amer. Math. Soc. 72 (2025), no. 7, 711–718,
  [doi:10.1090/noti3192](https://doi.org/10.1090/noti3192).
-/

section

namespace KaplanskyUInvariant

open QuadraticForm

/-- `IsUInvariant n` means that some field of characteristic not `2` has $u$-invariant $n$, i.e.
$n$ is the largest dimension of an anisotropic quadratic form over that field.

The field is taken in `Type` (universe $0$), which loses nothing. A quadratic form in $m$
variables is given by finitely many coefficients, so for fixed $n$ the property "characteristic
not $2$ and $u$-invariant $n$" is one first-order sentence in the language of rings: $1 + 1 \ne 0$,
some form in $n$ variables is anisotropic, and every form in $n + 1$ variables is isotropic (then
so is every form in more variables). By the downward Löwenheim–Skolem theorem, a field with this
property in any universe has a countable elementary subfield, which has the same property and is
isomorphic to a field in `Type`. Conversely, `ULift` moves a field in `Type` to any universe. -/
def IsUInvariant (n : ℕ) : Prop :=
  ∃ (F : Type) (_ : Field F) (_ : NeZero (2 : F)), IsGreatest (anisotropicDims F) n

/--
The expectation recorded in [MerkurjevParimala2025, §5.1]: every odd integer $\ge 9$ is a
$u$-invariant. By `u_invariant_values.variants.karpenko` this is open exactly for the integers
$2^r - 1$ and $2^r - 3$ with $r \ge 4$.
-/
theorem _root_.eureka_paper_kaplanskyuinvariant_u_invariant_values_odd :
    ∀ n, Odd n → 9 ≤ n → IsUInvariant n := by
  sorry
