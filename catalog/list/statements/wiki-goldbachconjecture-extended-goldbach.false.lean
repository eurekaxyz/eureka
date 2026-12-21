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

/-! Eureka open problem `wiki-goldbachconjecture-extended-goldbach`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/GoldbachConjecture.lean` at 5f895c05f41b, theorem `extended_goldbach`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Goldbach's conjecture

*References:*
- [Landau Problems Wikipedia Page](https://en.wikipedia.org/wiki/Landau%27s_problems#Twin_prime_conjecture)
- [Goldbach's Conjecture Wikipedia Page](https://en.wikipedia.org/wiki/Goldbach%27s_conjecture)
- [HaLi23] Hardy, G. H. and Littlewood, J. E. (1923). *Some problems of 'Partitio numerorum'; III:
  On the expression of a number as a sum of primes*. Acta Mathematica, 44, 1–70.
-/

section

open Asymptotics Filter

namespace GoldbachConjecture

/-- The negation of `eureka_wiki_goldbachconjecture_extended_goldbach`: settling the problem the other way. -/
theorem _root_.eureka_wiki_goldbachconjecture_extended_goldbach_false :
    ¬ (let C₂ : ℝ := ∏' p : { p : ℕ // p.Prime ∧ 3 ≤ p }, (1 - 1 / ((p : ℝ) - 1) ^ 2)
    (fun m : ℕ =>
      (((Finset.Icc 2 (2 * m - 2)).filter fun p => p.Prime ∧ (2 * m - p).Prime).card : ℝ))
      ~[atTop] fun m : ℕ =>
        2 * C₂ * (∏ p ∈ (2 * m).primeFactors.filter (3 ≤ ·), ((p : ℝ) - 1) / ((p : ℝ) - 2)) *
          (2 * (m : ℝ)) / Real.log (2 * (m : ℝ)) ^ 2) := by
  sorry
