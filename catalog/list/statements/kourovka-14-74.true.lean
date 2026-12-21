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

/-! Eureka open problem `kourovka-14-74`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/14_74.lean` at 5f895c05f41b, theorem `kourovka_14_74`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 14.74

by L. Pyber

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v51), Problem 14.74.
-/

section

namespace Kourovka.«14.74»

/--
Let $k(G)$ denote the number of conjugacy classes of a finite group $G$. Is it true that
$k(G)\leqslant k(P_{1})\cdots k(P_{s})$, where $P_{1},\ldots,P_{s}$ are Sylow subgroups of $G$
such that $|G|=|P_{1}|\cdots|P_{s}|$?

The condition $|G|=|P_{1}|\cdots|P_{s}|$ means that there is one Sylow $p$-subgroup $P_p$ for
each prime $p$ dividing $|G|$. All Sylow $p$-subgroups are conjugate, hence isomorphic, so
$k(P_p)$ does not depend on the choice of $P_p$.
-/
theorem _root_.eureka_kourovka_14_74 :
    ∀ (G : Type) (_ : Group G), Finite G →
      ∀ P : (p : (Nat.card G).primeFactors) → Sylow (p : ℕ) G,
        Nat.card (ConjClasses G) ≤
          ∏ p : (Nat.card G).primeFactors, Nat.card (ConjClasses (P p)) := by
  sorry
