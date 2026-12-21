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

/-! Eureka open problem `green-13-symmetriccolouringconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/13.lean` at 5f895c05f41b, theorem `green_13.variants.symmetricColouringConjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Green's Open Problem 13

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.13)
- [Go20] Gowers, W. T. "A uniform set with fewer than expected arithmetic progressions of
  length 4." Acta Mathematica Hungarica 161.2 (2020): 756-767.
- [DTZ25] Deng, Mingyang, Jonathan Tidor, and Yufei Zhao. "Uniform sets with few progressions
  via colourings." Mathematical Proceedings of the Cambridge Philosophical Society 179.1 (2025):
  79-103. [arXiv:2307.06914](https://arxiv.org/abs/2307.06914)
- [ShDo26] Shi, Ruizhe, and Yiqi Dong. "An improved upper bound for colorings without
  symmetrically colored $k$-term arithmetic progressions." (2026).
  [arXiv:2607.20752](https://arxiv.org/abs/2607.20752)
- [Da26] Davis, Cinna. [Ruzsa's question on progressions in uniform
  sets](https://itsdavis.com/solved-conjectures/results/ruzsa-uniform-progressions/) (2026).
-/

section

open Finset

namespace Green13

/--
The number of pairs $(n, d) \in (\mathbb{Z}/N\mathbb{Z})^2$ with $n, n + d, n + 2d, n + 3d \in A$.
This is $N^2 \Lambda_4(1_A)$ in the notation of [DTZ25]: progressions with $d = 0$ are counted,
and each nontrivial progression is counted twice (forwards and backwards).
-/
def fourAPCount {N : ℕ} [NeZero N] (A : Finset (ZMod N)) : ℕ :=
  #{p : ZMod N × ZMod N | p.1 ∈ A ∧ p.1 + p.2 ∈ A ∧ p.1 + 2 * p.2 ∈ A ∧ p.1 + 3 * p.2 ∈ A}

/--
A set $A \subseteq \mathbb{Z}/N\mathbb{Z}$ is `η`-Fourier uniform if every nontrivial Fourier
coefficient of $1_A$ has modulus at most $\eta N$, that is
$\left|\sum_{x \in A} e(rx/N)\right| \leq \eta N$ for all $r \neq 0$. For $r \neq 0$ these are
also the Fourier coefficients of $1_A - \alpha$.
-/
def IsFourierUniform {N : ℕ} [NeZero N] (η : ℝ) (A : Finset (ZMod N)) : Prop :=
  ∀ r : ZMod N, r ≠ 0 → ‖∑ x ∈ A, ZMod.stdAddChar (r * x)‖ ≤ η * N

/--
There is an absolute constant $c > 0$ such that, for every $\alpha \in (0, 1]$, every
sufficiently Fourier-uniform set $A \subseteq \mathbb{Z}/N\mathbb{Z}$ with $|A| \geq \alpha N$
and $N$ large contains at least $c \alpha^C N^2$ 4-term arithmetic progressions.

The quantifiers follow Gowers's conjecture as stated in [DTZ25, Conjecture 1.1]: the uniformity
parameter `η` and the threshold `N₀` may depend on `α`, the constant `c` may not.
-/
def ManyFourAPs (C : ℝ) : Prop :=
  ∃ c > (0 : ℝ), ∀ α : ℝ, 0 < α → α ≤ 1 → ∃ η > (0 : ℝ), ∃ N₀ : ℕ,
    ∀ N : ℕ, N₀ ≤ N → ∀ [NeZero N], ∀ A : Finset (ZMod N),
      α * N ≤ #A → IsFourierUniform η A → c * α ^ C * (N : ℝ) ^ 2 ≤ fourAPCount A

/--
A colouring `χ` of $\{1, \dots, N\}$ has no symmetrically coloured 4-term arithmetic progression
if there are no $n, d \geq 1$ with $n + 3d \leq N$, $\chi(n) = \chi(n + 3d)$ and
$\chi(n + d) = \chi(n + 2d)$ [DTZ25].
-/
def NoSymmetricFourAP {k : ℕ} (N : ℕ) (χ : ℕ → Fin k) : Prop :=
  ∀ n d : ℕ, 1 ≤ n → 1 ≤ d → n + 3 * d ≤ N →
    ¬ (χ n = χ (n + 3 * d) ∧ χ (n + d) = χ (n + 2 * d))

/--
For all $N$, there exists an $N^{o(1)}$-colouring of $\{1, \dots, N\}$ without symmetrically
coloured 4-term arithmetic progressions [DTZ25, Conjecture 1.6].
-/
def SymmetricColouringConjecture : Prop :=
  ∀ ε > (0 : ℝ), ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    ∃ k : ℕ, (k : ℝ) ≤ (N : ℝ) ^ ε ∧ ∃ χ : ℕ → Fin k, NoSymmetricFourAP N χ

/-- [DTZ25, Conjecture 1.6]. If true, the answer to Green's question is no
(`green_13.variants.of_symmetricColouringConjecture`). -/
theorem _root_.eureka_green_13_symmetriccolouringconjecture :
    SymmetricColouringConjecture := by
  sorry
