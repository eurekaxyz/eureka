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

/-! Eureka open problem `wiki-nakaiconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/NakaiConjecture.lean` at 5f895c05f41b, theorem `nakai_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The Nakai conjecture on rings of differential operators

Let $R$ be a finitely generated commutative integral domain over $\mathbb{C}$, representing the
coordinate ring of an irreducible complex affine algebraic variety $V$. Inside
$\operatorname{End}_{\mathbb{C}}(R)$, Grothendieck's filtration
$\mathcal{D}^k_{\mathbb{C}}(R)$ of algebraic linear differential operators is defined by taking
$\mathcal{D}^0_{\mathbb{C}}(R)$ to be the left $R$-multiplications $x \mapsto r x$ and
$\mathcal{D}^{k+1}_{\mathbb{C}}(R)$ to be the $\mathbb{C}$-linear maps $P : R \to R$ with
$[P, L_r] \in \mathcal{D}^k_{\mathbb{C}}(R)$ for all $r \in R$.

Grothendieck [Gr67, §16.11.2] proved that when $R$ is regular ($V$ is smooth), the differential
operator ring $\mathcal{D}_{\mathbb{C}}(R) = \bigcup_{k \ge 0} \mathcal{D}^k_{\mathbb{C}}(R)$ is
generated over $R$ by the $\mathbb{C}$-derivations $\operatorname{Der}_{\mathbb{C}}(R, R)$.
Nakai [Na61] conjectured the converse: if $\mathcal{D}_{\mathbb{C}}(R)$ is generated over $R$ by
$\operatorname{Der}_{\mathbb{C}}(R, R)$, then $R$ is regular. Mount and Villamayor [MV73] proved
Nakai's conjecture for curves ($\dim R = 1$).

*References:*
- [Wikipedia: Nakai conjecture](https://en.wikipedia.org/wiki/Nakai_conjecture)
- [Na61] Y. Nakai, *On the theory of differentials in commutative rings*, J. Math. Soc. Japan
  **13** (1961), 63–84.
- [Gr67] A. Grothendieck, *Éléments de géométrie algébrique. IV. Étude locale des schémas et des
  morphismes de schémas (Quatrième partie)*, Publ. Math. IHÉS **32** (1967), §16.11.2.
- [MV73] K. R. Mount and O. E. Villamayor, *On a conjecture of Y. Nakai*, Osaka J. Math. **10**
  (1973), 325–327.
-/

section

namespace NakaiConjecture

/-- Grothendieck's order-$k$ filtration $\mathcal{D}^k_{\mathbb{C}}(R) \subseteq
\operatorname{End}_{\mathbb{C}}(R)$ of algebraic linear differential operators on a commutative
$\mathbb{C}$-algebra $R$. -/
def grothendieckDiffOps (R : Type*) [CommRing R] [Algebra ℂ R] : ℕ → Set (Module.End ℂ R)
  | 0 => Set.range (LinearMap.mulLeft ℂ : R → Module.End ℂ R)
  | k + 1 =>
      {P : Module.End ℂ R | ∀ r : R,
        P.comp (LinearMap.mulLeft ℂ r) - (LinearMap.mulLeft ℂ r).comp P ∈
          grothendieckDiffOps R k}

/-- Predicate that $\bigcup_{k \ge 0} \mathcal{D}^k_{\mathbb{C}}(R)$ is generated as a subring
of $\operatorname{End}_{\mathbb{C}}(R)$ by left $R$-multiplications and $\mathbb{C}$-linear
derivations of $R$ (i.e. generated as an $R$-algebra by $\operatorname{Der}_{\mathbb{C}}(R, R)$). -/
def IsDiffOpsGeneratedByDerivations (R : Type*) [CommRing R] [Algebra ℂ R] : Prop :=
  (⋃ k : ℕ, grothendieckDiffOps R k) ⊆
    (Subring.closure
      (Set.range (LinearMap.mulLeft ℂ : R → Module.End ℂ R) ∪
        Set.range (Derivation.toLinearMap : Derivation ℂ R R → Module.End ℂ R)) :
      Set (Module.End ℂ R))

/-- **Nakai's conjecture** [Na61]: let $R$ be a finitely generated commutative integral domain
over $\mathbb{C}$. If $\mathcal{D}_{\mathbb{C}}(R)$ is generated over $R$ by
$\operatorname{Der}_{\mathbb{C}}(R, R)$, then $R$ is a regular ring. Because smoothness over
$\mathbb{C}$ (`IsRegularRing R`) and generation of $\mathcal{D}_{\mathbb{C}}$ by derivations are
Zariski-local on finite-type $\mathbb{C}$-schemes, Wikipedia's geometric formulation for complex
algebraic varieties reduces to this irreducible affine coordinate-ring statement. -/
theorem _root_.eureka_wiki_nakaiconjecture (R : Type*) [CommRing R] [IsDomain R] [Algebra ℂ R] [Algebra.FiniteType ℂ R] (hgen : IsDiffOpsGeneratedByDerivations R) :
    IsRegularRing R := by
  sorry
