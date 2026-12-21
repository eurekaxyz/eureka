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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-1220`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/1220.lean` at 5f895c05f41b, theorem `erdos_1220`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 1220

*References:*
- [erdosproblems.com/1220](https://www.erdosproblems.com/1220)
- [ErHa71] Erdős, Paul and Hajnal, András, Unsolved problems in set theory. Axiomatic Set
  Theory, Proc. Sympos. Pure Math. XIII Part I (1971), 17-48.
- [Ko25b] Komjáth, Péter, The Erdős–Hajnal problem list. Bull. Symb. Log. (2025), 418-461.
- [ShSt87] Shelah, Saharon and Stanley, Lee J., A theorem and some consistency results in
  partition calculus. Ann. Pure Appl. Logic 36 (1987), 119-152.
- [PALOMAR-2026-09-26-000001](https://palomar-registry.org/entry?id=PALOMAR-2026-09-26-000001&version=1):
  a Lean 4 proof, checked by Comparator and registered with the Palomar registry, that the
  affirmative answer to this problem is not provable in ZFC
  ([source](https://github.com/jbaelaw/erdos1220-lean/tree/9cb81ffa48ffb766127c7e485ccef77bd4160868)).
-/

section

open Cardinal Order Combinatorics

namespace Erdos1220

universe u

/--
Let $\lambda$ be a singular cardinal such that both $\lambda$ and $\mathrm{cf}(\lambda)$ are
$\aleph_0$-inaccessible. Does $\lambda \to (\lambda, \aleph_1)^2$ hold?

A cardinal $\kappa$ is $\aleph_0$-inaccessible if $\mu^{\aleph_0} < \kappa$ for every cardinal
$\mu < \kappa$. In the partition relation, colour $0$ asks for a homogeneous set of size
$\lambda$ and colour $1$ asks for one of size $\aleph_1$.

A problem of Erdős, Hajnal, and Rado [ErHa71], who note that the answer is positive under GCH.
The affirmative answer is not provable in ZFC: [PALOMAR-2026-09-26-000001] is a Lean 4 proof,
adapting the forcing of [ShSt87, §3], that some model of ZFC contains such a $\lambda$ with
$\lambda \not\to (\lambda, \aleph_1)^2$.
-/
theorem _root_.eureka_erdos_1220 :
    ∀ lam : Cardinal.{u}, lam.IsSingular →
      (∀ μ < lam, μ ^ ℵ₀ < lam) → (∀ μ < lam.ord.cof, μ ^ ℵ₀ < lam.ord.cof) →
      cardinalPartitionRel lam 2 2 (fun i => if (i : Ordinal) = 0 then lam else ℵ_ 1) := by
  sorry
