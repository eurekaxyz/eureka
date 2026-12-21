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

/-! Eureka open problem `arxiv-2303-02832-iteratedharmonic`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2303.02832/IteratedHarmonic.lean` at 5f895c05f41b, theorem `iteratedHarmonic_intCast_iff`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Iterated harmonic numbers

*Reference:* [arxiv/2303.02832](https://arxiv.org/abs/2303.02832)
**Iterated harmonic numbers**
by *J Marshall Ash, Michael Ash, Rafael Ash, Ángel Plaza*

The paper sets $h_1(n) = \sum_{k=1}^{n} 1/k$ and, for every integer $j \ge 2$, defines
$$h_j(n) := \sum_{k=1}^{n} \frac{1}{k\,h_1(k)\,h_2(k)\cdots h_{j-1}(k)}.$$
It notes that $h_j(1) = 1$ for every $j \ge 1$, and conjectures that for each $j \ge 2$
the only $j$th iterated harmonic number that is an integer is $h_j(1)$.

## Formalisation

The denominator of the $k$-th summand is $D_j(k) = k\,h_1(k)\cdots h_{j-1}(k)$, defined
recursively by $D_0(k) = 1$ and $D_{j+1}(k) = D_j(k)\,h_j(k)$. The index $0$ is an
auxiliary starting point that is not in the paper: it gives $D_1(k) = k$, so that
`iteratedHarmonic 1 n` is $h_1(n)$. Then `iteratedHarmonic j n` is
$h_j(n) = \sum_{k=1}^{n} 1/D_j(k)$.

`iteratedHarmonicDenom_eq_prod` recovers $D_{j+1}(k) = k\,h_1(k)\cdots h_j(k)$ and
`iteratedHarmonic_eq_sum` recovers the displayed formula for $h_{j+1}(n)$. The lemma
`iteratedHarmonic_one` records $h_j(1) = 1$. The conjecture itself is only stated.
-/

section

namespace Arxiv.«2303.02832»

/-- The denominator $D_j(k) = k\,h_1(k)\cdots h_{j-1}(k)$ of the $k$-th summand in the
definition of the $j$-th iterated harmonic number, given by $D_0(k) = 1$ and
$D_{j+1}(k) = D_j(k)\,h_j(k)$.

The index $j = 0$ is not part of the paper; it is the starting point of the recursion and
gives $D_1(k) = D_0(k)\,h_0(k) = k$. -/
def iteratedHarmonicDenom : ℕ → ℕ → ℚ
  | 0, _ => 1
  | j + 1, k =>
      iteratedHarmonicDenom j k * ∑ m ∈ Finset.Icc 1 k, 1 / iteratedHarmonicDenom j m

/-- The $j$-th iterated harmonic number
$h_j(n) = \sum_{k=1}^{n} \frac{1}{k\,h_1(k)\cdots h_{j-1}(k)}$, with $h_1(n) = \sum_{k=1}^{n} 1/k$.

The paper defines $h_j$ for $j \ge 1$. Here $j = 0$ gives the auxiliary sequence
$h_0(n) = n$ that the recursion for `iteratedHarmonicDenom` starts from. -/
def iteratedHarmonic (j n : ℕ) : ℚ :=
  ∑ k ∈ Finset.Icc 1 n, 1 / iteratedHarmonicDenom j k

/--
**Conjecture** (Ash, Ash, Ash and Plaza): for every $j \ge 2$,
the only $j$th iterated harmonic number that is an integer is $h_j(1) = 1$.
Equivalently, for positive $n$, the number $h_j(n)$ is an integer if and only if $n = 1$.

The hypothesis `1 ≤ n` restricts to the positive integers, as in the paper. Without it the
statement fails at $n = 0$, where the empty sum $h_j(0)$ is the integer $0$.
-/
theorem _root_.eureka_arxiv_2303_02832_iteratedharmonic (j n : ℕ) (hj : 2 ≤ j) (hn : 1 ≤ n) :
    (∃ m : ℤ, iteratedHarmonic j n = (m : ℚ)) ↔ n = 1 := by
  sorry
