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

/-! Eureka open problem `wiki-palindromicprime`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/PalindromicPrime.lean` at 5f895c05f41b, theorem `infinitude_question`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Palindromic primes in base 10

A palindromic prime is a prime whose base-ten expansion reads the same in both directions. It is
unknown whether there are infinitely many such primes.

*References:*
* [Wikipedia, Palindromic prime](https://en.wikipedia.org/wiki/Palindromic_prime)
* [OEIS A002385](https://oeis.org/A002385)
-/

section

namespace PalindromicPrime

/-- Reverse the base-ten digits of a natural number. -/
def reverse10 (n : ℕ) : ℕ :=
  Nat.ofDigits 10 (Nat.digits 10 n).reverse

/-- A palindromic prime is a prime fixed by base-ten digit reversal. -/
def IsPalindromicPrime (p : ℕ) : Prop :=
  p.Prime ∧ reverse10 p = p

/-- [Wikipedia's article on palindromic primes](https://en.wikipedia.org/wiki/Palindromic_prime)
states: "It is not known if there are infinitely many palindromic primes in base 10." -/
theorem _root_.eureka_wiki_palindromicprime :
    {p : ℕ | IsPalindromicPrime p}.Infinite := by
  sorry
