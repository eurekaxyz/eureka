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

/-! Eureka open problem `wiki-frobergconjecture-froberg-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/FrobergConjecture.lean` at 5f895c05f41b, theorem `froberg_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Fröberg conjecture on Hilbert series of generic ideals

Let $K$ be an infinite field (such as $\mathbb{C}$), let $R = K[x_1, \dots, x_n]$ be the
standard $\mathbb{N}$-graded polynomial ring in $n \ge 1$ variables, and fix positive degrees
$d_1, \dots, d_r \ge 1$. For homogeneous forms $f_j \in R_{d_j}$ generating
$I = (f_1, \dots, f_r)$, Fröberg [Fr85] proved a lexicographic lower bound for the quotient
Hilbert function $t \mapsto \dim_K (R / I)_t$ in terms of the power series
$$S_{n; d_1, \dots, d_r}(z) = \frac{\prod_{j=1}^r (1 - z^{d_j})}{(1 - z)^n}
  = \sum_{t=0}^{\infty} c_t z^t$$
truncated to zero from its first nonpositive coefficient onward, and conjectured that generic
forms achieve this bound in every degree. Over an infinite field $K$, generic achievement is
equivalent to the existence of at least one tuple $(f_1, \dots, f_r)$ achieving the bound.
Anick [An86] proved the conjecture for $n \le 3$ variables; $n \ge 4$ remains open in general.

The ideal Hilbert function `MvPolynomial.hilbertFunction` is defined in
`FormalConjecturesForMathlib.RingTheory.MvPolynomial.LexPlusPowers`.

*References:*
- [Wikipedia: Fröberg conjecture](https://en.wikipedia.org/wiki/Fr%C3%B6berg_conjecture)
- [Fr85] R. Fröberg, *An inequality for Hilbert series of graded algebras*, Math. Scand. **56**
  (1985), 117–144.
- [An86] D. J. Anick, *Thin algebras of embedding dimension three*, J. Algebra **100** (1986),
  235–259.
-/

section

namespace FrobergConjecture

/-- Coefficient $c_t$ of $z^t$ in $(1 - z)^{-n} \prod_{j=0}^{r-1} (1 - z^{d_j})$, obtained by
expanding $\prod_{j=0}^{r-1} (1 - z^{d_j})$ over subsets $S \subseteq \mathrm{Fin}\, r$ and
convolving with the coefficients $\binom{n + u - 1}{u}$ of $(1 - z)^{-n}$. -/
def frobergRawCoeff (n : ℕ) {r : ℕ} (d : Fin r → ℕ) (t : ℕ) : ℤ :=
  ∑ S ∈ (Finset.univ : Finset (Fin r)).powerset,
    if ∑ j ∈ S, d j ≤ t then
      (-1 : ℤ) ^ S.card *
        (Nat.choose (n + (t - ∑ j ∈ S, d j) - 1) (t - ∑ j ∈ S, d j) : ℤ)
    else 0

/-- Fröberg's predicted Hilbert function [Fr85, p. 120]: `frobergRawCoeff n d t` while all
coefficients `0 ≤ u ≤ t` are strictly positive, and `0` from the first nonpositive coefficient
onward (since $(R / I)_u = 0$ forces $(R / I)_t = 0$ for all $t \ge u$). -/
def frobergTruncatedCoeff (n : ℕ) {r : ℕ} (d : Fin r → ℕ) (t : ℕ) : ℕ :=
  if ∀ u ≤ t, 0 < frobergRawCoeff n d u then (frobergRawCoeff n d t).toNat else 0

/-- Degree-$t$ Hilbert function $\dim_K (K[x_1, \dots, x_n] / I)_t$ of the graded quotient by a
homogeneous ideal $I$, defined via `MvPolynomial.hilbertFunction`. -/
noncomputable def quotientHilbertFunction {K : Type*} [Field K] {n : ℕ}
    (I : Ideal (MvPolynomial (Fin n) K)) (t : ℕ) : ℕ :=
  Module.finrank K (MvPolynomial.homogeneousSubmodule (Fin n) K t) -
    MvPolynomial.hilbertFunction I t

/-- **Fröberg's conjecture** over $\mathbb{C}$: for $n \ge 1$ variables and positive degrees
$d_1, \dots, d_r \ge 1$, there exist homogeneous polynomials $f_j \in \mathbb{C}[x_1, \dots, x_n]$
of degrees $d_j$ whose quotient Hilbert function equals `frobergTruncatedCoeff n d t` in every
degree $t \ge 0$. By Zariski semicontinuity of $\dim_{\mathbb{C}} I_t$ together with Fröberg's
lexicographic lower bound [Fr85], existence of one such tuple is equivalent to a nonempty
Zariski-open (generic) set of tuples achieving the bound. -/
theorem _root_.eureka_wiki_frobergconjecture_froberg_conjecture (n r : ℕ) (hn : 1 ≤ n) (d : Fin r → ℕ) (hd : ∀ j, 1 ≤ d j) :
    ∃ f : Fin r → MvPolynomial (Fin n) ℂ,
      (∀ j, (f j).IsHomogeneous (d j)) ∧
      ∀ t : ℕ,
        quotientHilbertFunction (Ideal.span (Set.range f)) t =
          frobergTruncatedCoeff n d t := by
  sorry
