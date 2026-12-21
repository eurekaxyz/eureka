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

/-! Eureka open problem `wiki-kummervandiver`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/KummerVandiver.lean` at 5f895c05f41b, theorem `kummer_vandiver`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Kummer–Vandiver conjecture

*Reference:* [Wikipedia](https://en.wikipedia.org/wiki/Kummer%E2%80%93Vandiver_conjecture)
-/

section

open NumberField CyclotomicField IsCyclotomicExtension

namespace KummerVandiver

-- TODO(Paul-Lez): change `PNat` to `Nat` once the version of Mathlib we're on allows it.

/--
Kummer–Vandiver conjecture states that for every prime $p$, the class number of the maximal
real subfield of $\mathbb{Q}(\zeta_p)$ is not divisible by $p$.
--/

/-- The negation of `eureka_wiki_kummervandiver`: settling the problem the other way. -/
theorem _root_.eureka_wiki_kummervandiver_false :
    ¬ (∀ (p : ℕ+) (hp : p.Prime), ¬ ↑p ∣ (classNumber (maximalRealSubfield (CyclotomicField p ℚ)))) := by
  sorry
