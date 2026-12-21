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

/-! Eureka open problem `wiki-logrankconjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/LogRankConjecture.lean` at 5f895c05f41b, theorem `log_rank_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The log-rank conjecture

For a finite two-party Boolean function $f : X \times Y \to \mathrm{Bool}$, let $D(f)$ denote its
deterministic communication complexity and let $M_f$ denote its $\{0, 1\}$-valued matrix over
$\mathbb{R}$. Monochromatic rectangle decomposition yields
$D(f) \ge \log_2 \operatorname{rank}_{\mathbb{R}}(M_f)$ whenever $f$ is not identically false.

Lovász and Saks [LS88] conjectured that $D(f)$ is bounded above by a polynomial in
$\log_2 \operatorname{rank}_{\mathbb{R}}(M_f)$. Lovett [Lo16] established
$D(f) = O(\sqrt{\operatorname{rank}(M_f)} \log_2 \operatorname{rank}(M_f))$, and Sudakov and Tomon
[ST23] removed the logarithmic factor to obtain $D(f) = O(\sqrt{\operatorname{rank}(M_f)})$.

*References:*
- [Wikipedia: Log-rank conjecture](https://en.wikipedia.org/wiki/Log-rank_conjecture)
- [LS88] L. Lovász, M. Saks, *Lattices, Möbius functions and communication complexity*, in
  *Proceedings of the 29th Annual Symposium on Foundations of Computer Science (FOCS 1988)*, IEEE,
  1988, pp. 81–90.
- [Lo16] S. Lovett, *Communication is bounded by root of rank*, J. ACM **63** (2016), no. 1,
  Article 1, 1–9, https://doi.org/10.1145/2724704.
- [ST23] B. Sudakov, I. Tomon, *Matrix discrepancy and the log-rank conjecture*,
  [arXiv:2311.18524](https://arxiv.org/abs/2311.18524) (2023).
-/

section

namespace LogRankConjecture

/-- A deterministic two-party communication protocol tree on domains `X` and `Y` with Boolean
output. At each internal step, either the first party sends one bit (`sendLeft`) or the second
party sends one bit (`sendRight`). -/
inductive Protocol (X Y : Type*) : Type _
  | leaf (b : Bool) : Protocol X Y
  | sendLeft (f : X → Bool) (next : Bool → Protocol X Y) : Protocol X Y
  | sendRight (g : Y → Bool) (next : Bool → Protocol X Y) : Protocol X Y

/-- Evaluates a deterministic communication protocol `P` on input `(x, y)`. -/
def Protocol.eval {X Y : Type*} : Protocol X Y → X → Y → Bool
  | .leaf b, _, _ => b
  | .sendLeft f next, x, y => (next (f x)).eval x y
  | .sendRight g next, x, y => (next (g y)).eval x y

/-- Worst-case number of bits exchanged (tree depth) in a deterministic protocol `P`. -/
def Protocol.depth {X Y : Type*} : Protocol X Y → ℕ
  | .leaf _ => 0
  | .sendLeft _ next => 1 + max (next false).depth (next true).depth
  | .sendRight _ next => 1 + max (next false).depth (next true).depth

/-- Deterministic communication complexity $D(f)$ of $f : X \to Y \to \mathrm{Bool}$, defined as
the least depth of a protocol tree computing $f$. -/
noncomputable def detCommComplexity {X Y : Type*} (f : X → Y → Bool) : ℕ :=
  sInf {d : ℕ | ∃ P : Protocol X Y, P.eval = f ∧ P.depth ≤ d}

/-- Real $\{0, 1\}$-matrix $M_f$ associated with $f : X \to Y \to \mathrm{Bool}$. -/
def commMatrix {X Y : Type*} (f : X → Y → Bool) : Matrix X Y ℝ :=
  fun x y => if f x y then 1 else 0

/--
**The log-rank conjecture** [LS88]: there exist universal constants $C > 0$ and $c > 0$ such that
every finite two-party Boolean function $f$ satisfies
$D(f) \le C (\log_2 \operatorname{rank}_{\mathbb{R}}(M_f))^c + C$.
The additive $+ C$ term handles $\operatorname{rank}_{\mathbb{R}}(M_f) \le 1$, where
$\log_2 \operatorname{rank}_{\mathbb{R}}(M_f) = 0$ and $D(f) \le 2$.
-/
theorem _root_.eureka_wiki_logrankconjecture :
    ∃ C > (0 : ℝ), ∃ c > (0 : ℝ), ∀ (X Y : Type) [Fintype X] [Fintype Y] (f : X → Y → Bool),
      (detCommComplexity f : ℝ) ≤ C * (Real.logb 2 (commMatrix f).rank) ^ c + C := by
  sorry
