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

/-! Eureka open problem `arxiv-2603-17434-squarerootsofunitychains`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2603.17434/SquareRootsOfUnityChains.lean` at 5f895c05f41b, theorem `card_A_le_three`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Integers $a < n$ with $n \mid a^2 - 1$ and $a \mid n^2 - 1$

For a positive integer $n$, let $\mathcal{A}(n)$ be the set of integers $a$ with $1 \le a < n$,
$n \mid a^2 - 1$ and $a \mid n^2 - 1$. The paper shows $|\mathcal{A}(n)| < \log_2 n + 2$ for
composite $n$, that $|\mathcal{A}(n)| = 2$ for odd prime powers $n$, and that $|\mathcal{A}(n)|$ is
$2$ on average. It conjectures that $|\mathcal{A}(n)| \le 3$ for every $n$, and checks this for all
$n < 10^{15}$.

*Reference:* [arxiv/2603.17434](https://arxiv.org/abs/2603.17434)
**On the size of $\{a : 1 \le a < n, n \mid a^2 - 1, a \mid n^2 - 1\}$ for number $n$:
Connections to Fibonacci-like Sequences and Twin Primes**
by *Srikanth Cherukupally*
-/

section

namespace Arxiv.«2603.17434»

/-- The set of `a` with $1 \le a < n$, $n \mid a^2 - 1$ and $a \mid n^2 - 1$. Natural subtraction is
exact here, since $a \ge 1$ and $n \ge 1$ for every `a` in the range. -/
def A (n : ℕ) : Finset ℕ :=
  (Finset.Ioo 0 n).filter fun a => n ∣ a ^ 2 - 1 ∧ a ∣ n ^ 2 - 1

/-- The negation of `eureka_arxiv_2603_17434_squarerootsofunitychains`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2603_17434_squarerootsofunitychains_false :
    ¬ (∀ (n : ℕ), (A n).card ≤ 3) := by
  sorry
