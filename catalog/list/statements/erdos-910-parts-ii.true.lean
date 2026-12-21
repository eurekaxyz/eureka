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

/-! Eureka open problem `erdos-910-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/910.lean` at 5f895c05f41b, theorem `erdos_910.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 910

*References:*
- [erdosproblems.com/910](https://www.erdosproblems.com/910)
- [Er82e] Erdős, Paul, *Some of my favourite problems which recently have been solved*. (1982),
  59--79. [PDF](https://www.renyi.hu/~p_erdos/1982-33.pdf)
- [Er44] Erdős, P., *Some remarks on connected sets*. Bull. Amer. Math. Soc. 50 (1944), 442-446.
  [PDF](https://www.renyi.hu/~p_erdos/1944-06.pdf)
- [Ru58] Rudin, M. E., *A connected subset of the plane*. Fund. Math. 46 (1958), 15-24.
-/

section

open scoped Cardinal

namespace Erdos910

/--
If $n\geq 2$ does every connected set in $\mathbb{R}^n$ contain more than $2^{\aleph_0}$ many
connected subsets?

Erdős [Er82e, p. 77] asks this for connected sets of dimension greater than one; [Er44, p. 446]
asks, for these sets, for $2^{\mathfrak{c}}$ connected subsets. The condition $n\geq 2$ alone
would make the answer trivially no: a segment in $\mathbb{R}^2$ has only $2^{\aleph_0}$ connected
subsets, its intervals. So we require `1 < smallInductiveDimension X`, which agrees with the
covering dimension for subsets of $\mathbb{R}^n$. As in `erdos_910.parts.i`, single points are not
counted as connected sets [Er44, p. 445].

Rudin's set $M$ [Ru58] has at most $2^{\aleph_0}$ connected subsets, since each one with more than
one point is $M$ minus a countable set. But $M$ lies in Rudin's continuum
$I=\bigcap_n\Gamma_n^*$, where each $\Gamma_n$ is a chain of $2$-cells whose links have diameter
less than $1/n$ [Ru58, 1.1-1.2], so $I$, and hence $M$, has dimension at most one. Rudin's set
therefore does not answer this question as Erdős states it.
-/
theorem _root_.eureka_erdos_910_parts_ii :
    ∀ (n : ℕ) (X : Set (EuclideanSpace ℝ (Fin n))), IsConnected X →
      1 < smallInductiveDimension X →
      𝔠 < Cardinal.mk {Y : Set (EuclideanSpace ℝ (Fin n)) |
        Y ⊆ X ∧ IsConnected Y ∧ Y.Nontrivial} := by
  sorry
