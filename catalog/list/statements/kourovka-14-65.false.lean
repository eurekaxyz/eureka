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

/-! Eureka open problem `kourovka-14-65`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/14_65.lean` at 5f895c05f41b, theorem `kourovka_14_65`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Conjecture 14.65

by A. Moretó

*Reference:* [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v52), Problem 14.65.

- [CD96] C. Casolo and S. Dolfi, *Conjugacy class lengths of metanilpotent groups*, Rend. Sem.
  Mat. Univ. Padova, 96 (1996), 121–130.
- [Mo05] A. Moretó, Int. Math. Res. Not., 2005, no. 54, 3375–3383.
- [CD07] C. Casolo and S. Dolfi, *Prime divisors of irreducible character degrees and of
  conjugacy class sizes in finite groups*, J. Group Theory, 10, no. 5 (2007), 571–583.
-/

section

namespace Kourovka.«14.65»

/-- The negation of `eureka_kourovka_14_65`: settling the problem the other way. -/
theorem _root_.eureka_kourovka_14_65_false :
    ¬ (∀ (G : Type) (_ : Group G), Finite G →
      ∃ x : G,
        {p : ℕ | p.Prime ∧ ∃ y : G, p ∣ (ConjClasses.mk y).carrier.ncard}.ncard ≤
          3 * (ConjClasses.mk x).carrier.ncard.primeFactors.card) := by
  sorry
