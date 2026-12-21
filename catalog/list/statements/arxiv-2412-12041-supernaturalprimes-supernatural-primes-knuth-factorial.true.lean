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

/-! Eureka open problem `arxiv-2412-12041-supernaturalprimes-supernatural-primes-knuth-factorial`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2412.12041/SupernaturalPrimes.lean` at 5f895c05f41b, theorem `supernatural_primes_knuth_factorial`: the other theorems of the file and the project's own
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

/-- The class of Remark 3.4 of the reference: functions built from the identity and the positive
constants by pointwise addition, multiplication, Knuth's up-arrows $\uparrow^k$ for every
$k \ge 1$, and the factorial. Here $a \uparrow^k b$ is `hyperoperation (k + 2) a b`, so that
$\uparrow^1$ is exponentiation. All values are positive. -/
inductive IsKnuthFactorial : (ℕ+ → ℕ) → Prop
  /-- The identity is in the class. -/
  | id : IsKnuthFactorial fun n => (n : ℕ)
  /-- Positive constants are in the class. -/
  | const (c : ℕ) (hc : 0 < c) : IsKnuthFactorial fun _ => c
  /-- The class is closed under pointwise addition. -/
  | add {f g : ℕ+ → ℕ} : IsKnuthFactorial f → IsKnuthFactorial g →
      IsKnuthFactorial fun n => f n + g n
  /-- The class is closed under pointwise multiplication. -/
  | mul {f g : ℕ+ → ℕ} : IsKnuthFactorial f → IsKnuthFactorial g →
      IsKnuthFactorial fun n => f n * g n
  /-- The class is closed under Knuth's up-arrow $\uparrow^k$ for every $k \ge 1$. -/
  | arrow (k : ℕ) (hk : 1 ≤ k) {f g : ℕ+ → ℕ} : IsKnuthFactorial f → IsKnuthFactorial g →
      IsKnuthFactorial fun n => hyperoperation (k + 2) (f n) (g n)
  /-- The class is closed under the factorial. -/
  | fact {f : ℕ+ → ℕ} : IsKnuthFactorial f → IsKnuthFactorial fun n => (f n).factorial

/-- **The extended supernatural primes conjecture** (Remark 3.4 of the reference). Every function
of the extended class with infinite image takes a value that is not prime. -/
theorem _root_.eureka_arxiv_2412_12041_supernaturalprimes_supernatural_primes_knuth_factorial (f : ℕ+ → ℕ) (hf : IsKnuthFactorial f) (hi : (Set.range f).Infinite) :
    ∃ n, ¬(f n).Prime := by
  sorry
