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

/-! Eureka open problem `kourovka-21-89`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Kourovka/21_89.lean` at 5f895c05f41b, theorem `kourovka_21_89`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Conjecture 21.89

by D. MacHale

*References:*
- [The Kourovka Notebook](https://arxiv.org/abs/1401.0300v50), Problem 21.89.
- [OEIS A046668](https://oeis.org/A046668)
- R. Heffernan and D. MacHale, *The genesis of a conjecture in number theory*,
  Irish Math. Soc. Bull. 93 (2024), 39–41,
  [doi:10.33232/BIMS.0093.39.41](https://doi.org/10.33232/BIMS.0093.39.41).
-/

section

namespace Kourovka.«21.89»

/--
For $n>39$, is it true that the number of conjugacy classes in the symmetric group $S_n$ of
degree $n$ is never a divisor of the order of $S_n$? In other words, is it true that, for
$n>39$, the number $p(n)$ of integer partitions of $n$ is never a divisor of $n!$?
-/
theorem _root_.eureka_kourovka_21_89 :
    ∀ n > 39, ¬ (Nat.partitionNumber n) ∣ n.factorial := by
  sorry
