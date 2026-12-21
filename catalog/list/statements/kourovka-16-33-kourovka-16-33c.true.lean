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

/-! Eureka open problem `kourovka-16-33-kourovka-16-33c`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/16_33.lean` at 5f895c05f41b, theorem `kourovka_16_33c`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 16.33

by G. Glauberman

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 16.33.

- [Gl97] G. Glauberman, *Large abelian subgroups of finite $p$-groups*, J. Algebra, 196 (1997),
  301–338.
- [AG98] J. L. Alperin and G. Glauberman, *Limits of abelian subgroups of finite $p$-groups*,
  J. Algebra, 203 (1998), 533–566.
- [Gl04] G. Glauberman, *Large subgroups of small class in finite $p$-groups*, J. Algebra, 272
  (2004), 128–153.
-/

section

namespace Kourovka.«16.33»

/--
c) If $p=3$ and $A$ is elementary abelian, does $G$ contain an elementary abelian subgroup $B$ of
order $3^{n}$ that is normal in $\langle B^{G}\rangle$?

A $3$-group is elementary abelian if it is abelian and $x^3 = 1$ for each of its elements $x$.

The dihedral group of order $32$ shows that the third question has negative answer for $p=2$.
-/
theorem _root_.eureka_kourovka_16_33_kourovka_16_33c :
    ∀ (G : Type) (_ : Group G), Finite G → IsPGroup 3 G →
      ∀ (A : Subgroup G) (n : ℕ), IsMulCommutative A → (∀ a ∈ A, a ^ 3 = 1) →
        Nat.card A = 3 ^ n →
        ∃ B : Subgroup G, IsMulCommutative B ∧ (∀ b ∈ B, b ^ 3 = 1) ∧ Nat.card B = 3 ^ n ∧
          (B.subgroupOf (Subgroup.normalClosure (B : Set G))).Normal := by
  sorry
