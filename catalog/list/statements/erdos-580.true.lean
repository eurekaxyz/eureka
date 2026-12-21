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

/-! Eureka open problem `erdos-580`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/580.lean` at 5f895c05f41b, theorem `erdos_580`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 580

*References:*
- [erdosproblems.com/580](https://www.erdosproblems.com/580)
- [AKS95] Ajtai, Miklós, Komlós, János, and Szemerédi, Endre, *On a conjecture of Loebl*.
  Graph theory, combinatorics, and algorithms, Vol. 1, 2 (1995), 1135-1146.
- [Zh11] Zhao, Yi, *Proof of the $(n/2-n/2-n/2)$ conjecture for large $n$*.
  Electron. J. Combin. (2011), Paper 27, 61.
-/

section

namespace Erdos580

open Filter SimpleGraph

open scoped Classical in
/--
Let $G$ be a graph on $n$ vertices such that at least $n/2$ vertices have degree at least
$n/2$. Must $G$ contain every tree on at most $n/2$ vertices?
-/
theorem _root_.eureka_erdos_580 :
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      n ≤ 2 * (Finset.univ.filter (fun v => n ≤ 2 * G.degree v)).card →
        ∀ m : ℕ, 2 * m ≤ n → ∀ T : SimpleGraph (Fin m), T.IsTree → T.IsContained G := by
  sorry
