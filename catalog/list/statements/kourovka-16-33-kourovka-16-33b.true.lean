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

/-! Eureka open problem `kourovka-16-33-kourovka-16-33b`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/16_33.lean` at 5f895c05f41b, theorem `kourovka_16_33b`: the other theorems of the file and the project's own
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
Suppose that a finite $p$-group $G$ has an abelian subgroup $A$ of order $p^{n}$. Does $G$
contain an abelian subgroup $B$ of order $p^{n}$ that is normal in $\langle B^{G}\rangle$
b) if $p=2$?
-/
theorem _root_.eureka_kourovka_16_33_kourovka_16_33b :
    ∀ (G : Type) (_ : Group G), Finite G → IsPGroup 2 G →
      ∀ (A : Subgroup G) (n : ℕ), IsMulCommutative A → Nat.card A = 2 ^ n →
        ∃ B : Subgroup G, IsMulCommutative B ∧ Nat.card B = 2 ^ n ∧
          (B.subgroupOf (Subgroup.normalClosure (B : Set G))).Normal := by
  sorry
