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

/-! Eureka open problem `erdos-425-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/425.lean` at 5f895c05f41b, theorem `erdos_425.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 425

*Reference:* [Erdős Problem 425](https://www.erdosproblems.com/425)
-/

section

namespace Erdos425

open Filter
open scoped Topology

/-- A finite set has distinct pairwise products if $ab = cd$, for elements satisfying
$a < b$ and $c < d$, implies $(a,b) = (c,d)$. -/
def PairProductDistinct (A : Finset ℕ) : Prop :=
  ∀ ⦃a b c d : ℕ⦄,
    a ∈ A → b ∈ A → c ∈ A → d ∈ A → a < b → c < d →
      a * b = c * d → a = c ∧ b = d

/-- The maximum cardinality $F(n)$ of a subset of $\{1,\ldots,n\}$ with distinct
pairwise products. -/
noncomputable def pairProductExtremal (n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest
    (fun m => ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 n ∧ PairProductDistinct A ∧ A.card = m) n

/--
For `r`, all products over `r` distinct elements of `A` are distinct.  We use
finite subsets of `A` of cardinality exactly `r`.
-/
def RProductsDistinct (r : ℕ) (A : Finset ℕ) : Prop :=
  ∀ ⦃S T : Finset ℕ⦄,
    S ⊆ A → T ⊆ A → S.card = r → T.card = r → S.prod id = T.prod id → S = T

/-- If all products of $r$ distinct elements of $A \subseteq \{1,\ldots,n\}$ are
distinct, must
$$|A| \leq \pi(n) + O\bigl(n^{(r+1)/(2r)}\bigr)?$$ -/
theorem _root_.eureka_erdos_425_parts_ii :
    ∀ r : ℕ, 1 ≤ r → ∃ C : ℝ, 0 < C ∧
    ∀ᶠ n in atTop, ∀ A : Finset ℕ, A ⊆ Finset.Icc 1 n → RProductsDistinct r A →
      (A.card : ℝ) ≤ (Nat.primeCounting n : ℝ) +
        C * (n : ℝ) ^ (((r : ℝ) + 1) / (2 * r)) := by
  sorry
