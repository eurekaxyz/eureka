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

/-! Eureka open problem `arxiv-2609-04980-erdossierpinskigeneralized-generalized-erdos-sierpinski`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2609.04980/ErdosSierpinskiGeneralized.lean` at 5f895c05f41b, theorem `generalized_erdos_sierpinski`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# A generalized Erdős–Sierpiński conjecture

Let $\sigma$ be the sum-of-divisors function. The classical Erdős–Sierpiński conjecture asserts that
$\sigma(n + 1) = \sigma(n)$ has infinitely many solutions $n$. Fatehizadeh and Luca conjecture that
for all positive integers $h$ and $k$ the equation $\sigma(n + h) = k \cdot \sigma(n)$ has
infinitely many solutions. The case $h = k = 1$ is the classical conjecture.

For comparison, they show that for each fixed $h$ the number of solutions up to $x$ of
$\sigma(n) \mid \sigma(n + h)$ is $O_h(x / (\log x)^2)$, and that the set of solutions of
$\sigma(n + 1) = 2 \cdot \sigma(n)$ is infinite under Schinzel's Hypothesis H.

*Reference:* [arxiv/2609.04980](https://arxiv.org/abs/2609.04980)
**On the Divisibility Relation $\sigma(n) \mid \sigma(n + h)$ and a Generalized Erdős–Sierpiński
Conjecture**
by *Amirali Fatehizadeh and Florian Luca*
-/

section

namespace Arxiv.«2609.04980»

open scoped ArithmeticFunction.sigma

/--
**Generalized Erdős–Sierpiński conjecture.** For all positive integers $h$ and $k$, there are
infinitely many positive integers $n$ with $\sigma(n + h) = k \cdot \sigma(n)$.
-/
theorem _root_.eureka_arxiv_2609_04980_erdossierpinskigeneralized_generalized_erdos_sierpinski (h k : ℕ) (hh : 0 < h) (hk : 0 < k) :
    {n : ℕ | 0 < n ∧ σ 1 (n + h) = k * σ 1 n}.Infinite := by
  sorry
