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

/-! Eureka open problem `oeis-9`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/OEIS/9.lean` at 5f895c05f41b, theorem `strict_partition_nondivisibility`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Partitions into distinct parts

The strict partition number $q(n)$ counts partitions of $n$ into distinct positive integers.
For instance, $q(4)=2$ from the partitions $4$ and $3+1$. The unrestricted count $p(n)$
also allows repeated parts.

*References:*
- [A000009](https://oeis.org/A000009)
- [A000041](https://oeis.org/A000041)
-/

section

namespace OeisA9

/-- The number of partitions of $n$ with no repeated part. -/
def a (n : ℕ) : ℕ := (Nat.Partition.distincts n).card

/--
"Conjecture: For each integer n > 7, a(n) divides none of p(n), p(n) - 1 and p(n) + 1,
where p(n) is the number of partitions of n given by A000041."
-/
theorem _root_.eureka_oeis_9 :
    ∀ n : ℕ, 7 < n →
    ¬ a n ∣ Nat.partitionNumber n ∧ ¬ a n ∣ Nat.partitionNumber n - 1 ∧
      ¬ a n ∣ Nat.partitionNumber n + 1 := by
  sorry
