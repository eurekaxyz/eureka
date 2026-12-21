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

/-! Eureka open problem `wiki-collatzconjecture-not-ismcycle-101`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/CollatzConjecture.lean` at 5f895c05f41b, theorem `not_isMCycle_101`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Collatz conjecture

*References:*
* [Wikipedia](https://en.wikipedia.org/wiki/Collatz_conjecture)
* [erdosproblems.com/1135](https://www.erdosproblems.com/1135)
* [Gu04] Guy, Richard K., Unsolved problems in number theory. (2004), xviii+437.
* [La10] Lagarias, Jeffrey C., The {$3x+1$} problem: an overview. (2010), 3--29.
* [La16] Lagarias, Jeffrey C., Erdős, Klarner, and the {$3x+1$} problem. Amer. Math. Monthly
  (2016), 753--776.
* [La85] Lagarias, Jeffrey C., The {$3x+1$} problem and its generalizations. Amer. Math. Monthly
  (1985), 3--23.
* [Ba25] Bařina, David, Improved verification limit for the convergence of the Collatz
  conjecture. J. Supercomput. **81** (2025), 810.
  [DOI](https://doi.org/10.1007/s11227-025-07337-0)
* [El93] Eliahou, Shalom, The {$3x+1$} problem: new lower bounds on nontrivial cycle lengths.
  Discrete Math. **118** (1993), 45--56.
* [He23] Hercher, Christian, There are no Collatz $m$-cycles with $m \le 91$. J. Integer Seq.
  **26** (2023), Article 23.3.5.
* [Rh87] Rhin, Georges, Approximants de Padé et mesures d'irrationalité de $\log 2$, $\log 3$ et
  $\log(2/3)$. Séminaire de Théorie des Nombres, Paris 1985–86, Progr. Math. **71**, Birkhäuser
  (1987), 153--164.
* [Wa26] Wang, Xinjun, Non-existence of Collatz $m$-cycles for $m \le 95$. Zenodo (2026).
  [DOI](https://doi.org/10.5281/zenodo.21017296)
* [Ma26] Mazur, Lech, Explicit positive-density Collatz convergence in logarithmic time.
  Manuscript, version 2.1 (2026).
  [PDF](https://proofatlas.ai/papers/positive-density-log-time-collatz/Mazur_Explicit_Positive_Density_Collatz_Convergence_in_Logarithmic_Time_v2.pdf)
* [Sh26] Shaik, Idris Ali, Positive density of Collatz convergence at every rate above
  $3/\log(4/3)$. Preprint (2026). [DOI](https://doi.org/10.5281/zenodo.22871622)
* [Lau26] Lau, Kenny, Explicit positive lower density for the Collatz Conjecture.
  Preprint (2026). [hexagon:2610.00249](https://hexagonmath.org/2610.00249)
* [Da26] Davis, Cinna, Quantitative refinements of explicit positive lower density for Collatz
  convergence. Notes (2026).
  [GitHub](https://github.com/1337isnot1337/collatz/blob/4cb67ce4ef9c614cda1f5d560f67f852877a957f/research/lau-density-constants.md)
* [Ban26] Banthia, Rahil, Explicit positive density for Collatz convergence at
  $1/2^{2^{2^{116}}}$. Lean formalization (2026).
  [GitHub](https://github.com/anotb/collatz-density-116)
-/

section

namespace CollatzConjecture

/--
Consider the following operation on the natural numbers:
If the number is even, divide it by two.
If the number is odd, triple it and add one.
-/
def collatzStep (n : ℕ) : ℕ :=
  if Even n then n / 2 else 3 * n + 1

open Finset in
/--
For $c \ge 0$, `HasLogTimeDensity c` says that for every $N$, at least $\lfloor cN \rfloor$ of
the $n < N$ reach $1$ within $\lfloor 10.46 \log n \rfloor$ steps of `collatzStep`. Since $0$
never reaches $1$, only positive $n$ are counted.
-/
def HasLogTimeDensity (c : ℚ) : Prop :=
  ∀ N : ℕ, ⌊c * N⌋₊ ≤
    #{n ∈ range N | ∃ m ≤ ⌊(10.46 : ℝ) * Real.log (n : ℕ)⌋₊, collatzStep^[m] n = 1}

/--
The shortcut Collatz map $T(n)$, sending even $n$ to $n / 2$ and odd $n$ to $(3n + 1) / 2$.
-/
def collatzShortcut (n : ℕ) : ℕ :=
  if Even n then n / 2 else (3 * n + 1) / 2

/--
A positive integer $n$ lies on a Collatz $m$-cycle if the orbit of $n$ under `collatzShortcut` is
periodic with some positive period $p$ containing $p$ distinct elements and exactly $m$ local minima.
-/
def IsMCycle (m n : ℕ) : Prop :=
  0 < n ∧ ∃ p > 0, collatzShortcut^[p] n = n ∧
    ((List.range p).map (collatzShortcut^[·] n)).Nodup ∧
    ((Finset.range p).filter fun i =>
      collatzShortcut^[i + 1] n < collatzShortcut^[i] n ∧
      collatzShortcut^[i + 1] n < collatzShortcut^[i + 2] n).card = m

/--
It is open whether a non-trivial Collatz $101$-cycle exists (for $m \le 91$, see Hercher (2023)
[He23] and `not_isMCycle_of_le_91_of_barina`; for $m \le 95$, see Wang (2026) [Wa26]).
-/
theorem _root_.eureka_wiki_collatzconjecture_not_ismcycle_101 (n : ℕ) (hn : 2 < n) :
    ¬ IsMCycle 101 n := by
  sorry
