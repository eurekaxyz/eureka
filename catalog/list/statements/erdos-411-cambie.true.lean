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

/-! Eureka open problem `erdos-411-cambie`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/411.lean` at 5f895c05f41b, theorem `erdos_411.variants.cambie`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 411

*References:*
- [erdosproblems.com/411](https://www.erdosproblems.com/411)
- [ErGr80] P. Erdős and R. L. Graham, *Old and new problems and results in combinatorial number
  theory*. Monographies de L'Enseignement Mathématique (1980), p. 81.
- [OEIS A383044](https://oeis.org/A383044): numbers $m$ with $\phi(m) + \phi(m + \phi(m)) = m$.
- [Ste25] S. Steinerberger, *On an iterated arithmetic function problem of Erdős and Graham*,
  arXiv:2504.08023 (2025), §2.1.
-/

section

namespace Erdos411

open Filter Nat

/-- The map $g(n) = n + \phi(n)$. -/
def g (n : ℕ) : ℕ := n + φ n

/--
Cambie conjectures (comments on the problem page) that the only solutions have $r = 2$ and that
the orbit of $n$ reaches $2^l p$ for some $l \geq 1$ and $p \in \{2, 3, 5, 7, 35, 47\}$.

The membership is stated for an iterate `g^[j] p.1` rather than for `p.1` itself. Requiring it of
the seed would be strictly stronger and false: $(18, 2)$ is a solution whose odd part is $9$, so
it is excluded by any condition imposed directly on the seed, while `g^[1] 18 = 24 = 2 ^ 3 * 3`
lies in the family. Taking $j = 0$ recovers the seed case.
-/
theorem _root_.eureka_erdos_411_cambie :
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ ∀ᶠ k in atTop, g^[k + p.2] p.1 = 2 * g^[k] p.1} =
      {p : ℕ × ℕ | p.2 = 2 ∧ ∃ j l, 1 ≤ l ∧
        ∃ q ∈ ({2, 3, 5, 7, 35, 47} : Finset ℕ), g^[j] p.1 = 2 ^ l * q} := by
  sorry
