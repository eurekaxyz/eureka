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

/-! Eureka open problem `erdos-596-k4-k3-exceptional-iff`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/596.lean` at 5f895c05f41b, theorem `erdos_596.variants.K4_K3_exceptional_iff`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 596

*References:*
- [erdosproblems.com/596](https://www.erdosproblems.com/596)
- [Er87] Erdős, P., *Some problems on finite and infinite graphs*, in *Logic and combinatorics*
  (Arcata, Calif., 1985), Contemp. Math. **65** (1987), 223–228.
- [NeRo75] Nešetřil, J. and Rödl, V., *Type theory of partition properties of graphs*, in
  *Infinite and finite sets* (Colloq., Keszthely, 1973), Colloq. Math. Soc. János Bolyai **10**
  (1975), 405–412.
- [NeRo87] Nešetřil, J. and Rödl, V., *Strong Ramsey theorems for Steiner systems*,
  *Trans. Amer. Math. Soc.* **303** (1987), 183–192.
-/

section

open SimpleGraph

namespace Erdos596

/-- Whether $(K_4, K_3)$ is Erdős–Hajnal exceptional is precisely the content of
Erdős Problem 595. The finite Ramsey property holds (Folkman 1970, Nešetřil–Rödl
[NeRo75]); the open part is whether every $K_4$-free graph is a countable union of
triangle-free graphs. -/
theorem _root_.eureka_erdos_596_k4_k3_exceptional_iff :
    IsErdosHajnalExceptional (completeGraph (Fin 4)) (completeGraph (Fin 3)) := by
  sorry
