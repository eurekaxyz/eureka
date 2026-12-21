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

/-! Eureka open problem `arxiv-2412-12041-supernaturalprimes-supernatural-primes-infinite`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2412.12041/SupernaturalPrimes.lean` at 5f895c05f41b, theorem `supernatural_primes_infinite`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The supernatural primes conjecture

A natural function is a map $f : \mathbb{N}_{>0} \to \mathbb{N}_{>0}$ built from the identity and
the constants by finitely many pointwise additions, multiplications and exponentiations. Every
natural function is constant or strictly increasing. The conjecture states that no non-constant
natural function takes only prime values, that is, the set of prime numbers is supernatural.

Remark 3.4 of the reference proposes to extend the conjecture to the larger class of functions
built also with Knuth's up-arrows $\uparrow^k$, $k \ge 1$, and possibly with the factorial.

*Reference:*
- [arxiv/2412.12041](https://arxiv.org/abs/2412.12041)
  **Conjecture: the set of prime numbers is supernatural** by *Arnaud Mayeux*, C. R. Acad. Bulgare
  Sci. **78** (2025), no. 11, 1585–1592,
  [doi:10.7546/CRABS.2025.11.01](https://doi.org/10.7546/CRABS.2025.11.01), Conjecture 2.1,
  Proposition 3.1 and Remark 3.4.
-/

section

namespace Arxiv.«2412.12041»

/-- `IsNatural f` holds when `f` is built from the identity and the constants by finitely many
pointwise additions, multiplications and exponentiations. -/
inductive IsNatural : (ℕ+ → ℕ+) → Prop
  /-- The identity is natural. -/
  | id : IsNatural fun n => n
  /-- Constants are natural. -/
  | const (c : ℕ+) : IsNatural fun _ => c
  /-- Natural functions are closed under pointwise addition. -/
  | add {f g : ℕ+ → ℕ+} : IsNatural f → IsNatural g → IsNatural fun n => f n + g n
  /-- Natural functions are closed under pointwise multiplication. -/
  | mul {f g : ℕ+ → ℕ+} : IsNatural f → IsNatural g → IsNatural fun n => f n * g n
  /-- Natural functions are closed under pointwise exponentiation. -/
  | pow {f g : ℕ+ → ℕ+} : IsNatural f → IsNatural g → IsNatural fun n => f n ^ (g n : ℕ)

/-- An equivalent form of `supernatural_primes` (see Proposition 3.1 of the reference): every
non-constant natural function takes infinitely many values that are not prime. -/
theorem _root_.eureka_arxiv_2412_12041_supernaturalprimes_supernatural_primes_infinite (f : ℕ+ → ℕ+) (hf : IsNatural f) (hc : ¬∃ c, ∀ n, f n = c) :
    {n : ℕ+ | ¬(f n : ℕ).Prime}.Infinite := by
  sorry
