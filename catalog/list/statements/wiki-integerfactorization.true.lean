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

/-! Eureka open problem `wiki-integerfactorization`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/IntegerFactorization.lean` at 5f895c05f41b, theorem `isPolyTime_primeFactorsList`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Polynomial-time computability of factoring

This file formalizes the open problem of whether natural number / integer factorization can be computed in
polynomial time on a deterministic classical Turing machine.

More precisely, it formalizes the following statement:
Can the prime factorization of a natural number be computed in polynomial time
(on a deterministic classical Turing machine)?

*References:*
- [Wikipedia: List of unsolved problems in computer science](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_computer_science)
- [Wikipedia: Integer factorization](https://en.wikipedia.org/wiki/Integer_factorization)

-/

section

namespace PolyTime

open ComplexityTheory

/--
**The integer factorization problem**: Can the prime factorization of a positive integer
be computed in polynomial time?

We state the problem by asking if `Nat.primeFactorsList` is polynomial-time computable
(assuming typical encodings of ℕ and List ℕ into bitstrings).

*Reference:* [Wikipedia](https://en.wikipedia.org/wiki/Integer_factorization) -/
theorem _root_.eureka_wiki_integerfactorization :
    IsPolyTime Nat.primeFactorsList := by
  sorry
