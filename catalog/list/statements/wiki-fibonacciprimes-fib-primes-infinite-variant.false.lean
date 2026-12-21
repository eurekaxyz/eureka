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

/-! Eureka open problem `wiki-fibonacciprimes-fib-primes-infinite-variant`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/FibonacciPrimes.lean` at 5f895c05f41b, theorem `fib_primes_infinite.variant`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Fibonacci Primes

*Reference:* [Wikipedia](https://en.wikipedia.org/wiki/Fibonacci_prime)
-/

section

namespace FibonacciPrimes

/-- The negation of `eureka_wiki_fibonacciprimes_fib_primes_infinite_variant`: settling the problem the other way. -/
theorem _root_.eureka_wiki_fibonacciprimes_fib_primes_infinite_variant_false :
    ¬ ({n : ℕ | n.fib.Prime}.Infinite) := by
  sorry
