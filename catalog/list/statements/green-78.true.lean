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

/-! Eureka open problem `green-78`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/78.lean` at 5f895c05f41b, theorem `green_78.variants.strong_breuillard_green`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ben Green's Open Problem 78

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.78)
- [JT20] Jing, Y. and Tran, C.-M., *Minimal and nearly minimal measure expansions in connected
  unimodular groups*. [arXiv:2006.01824](https://arxiv.org/abs/2006.01824)
- [JTZ23] Jing, Y., Tran, C.-M. and Zhang, R., *Measure doubling of small sets in
  $SO(3,\mathbb{R})$*. [arXiv:2304.09619](https://arxiv.org/abs/2304.09619)
-/

section

open MeasureTheory Pointwise

namespace Green78

/-- The rotation group $SO(3)$, as the group of real $3 \times 3$ orthogonal matrices of
determinant $1$, with the subspace topology from the matrices. -/
abbrev SO3 := ↥(Matrix.specialOrthogonalGroup (Fin 3) ℝ)

/--
**Strong Breuillard--Green conjecture** [JTZ23, Conjecture 1.3]: if $A \subset SO(3)$ is open
then $\mu(A^2) \ge \min\{1, 4\mu(A)(1 - \mu(A))\}$. The conjecture in [JTZ23] also describes the
sets for which equality holds; only the inequality is stated here.
-/
theorem _root_.eureka_green_78 [MeasurableSpace SO3] [BorelSpace SO3] (μ : Measure SO3) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant] :
    ∀ A : Set SO3, IsOpen A →
      min 1 (4 * μ.real A * (1 - μ.real A)) ≤ μ.real (A * A) := by
  sorry
