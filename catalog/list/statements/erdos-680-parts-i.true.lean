/-
Copyright 2025 The Formal Conjectures Authors.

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

/-! Eureka open problem `erdos-680-parts-i`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/680.lean` at 5f895c05f41b, theorem `erdos_680.parts.i`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 680

*Reference:* [erdosproblems.com/680](https://www.erdosproblems.com/680)
-/

section


namespace Erdos680

open Real

/--
Is it true that, for all sufficiently large $n$, there exists some $k$ such that
$$
p(n+k)>k^2+1,
$$
where $p(m)$ denotes the least prime factor of $m$?
-/
theorem _root_.eureka_erdos_680_parts_i :
    ∀ᶠ (n : ℕ) in .atTop, ∃ k ≠ 0, (n + k).minFac > k^2 + 1 := by
  sorry
