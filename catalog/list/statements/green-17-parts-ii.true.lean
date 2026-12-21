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

/-! Eureka open problem `green-17-parts-ii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/17.lean` at 5f895c05f41b, theorem `green_17.parts.ii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Ben Green's Open Problem 17

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.17)
- [Hą20] Hązła, J., *On arithmetic progressions in symmetric sets in finite field model*.
  Electron. J. Combin. 27 (2020), no. 3, Paper No. 3.61.
  [arXiv:1811.09947](https://arxiv.org/abs/1811.09947)
- [BKLM24] Bhangale, A., Khot, S., Liu, Y. P. and Minzer, D., *On approximability of satisfiable
  $k$-CSPs: VI*. [arXiv:2411.15133](https://arxiv.org/abs/2411.15133) (2024).
-/

section

open Filter Asymptotics

namespace Green17

/--
`IsRestrictedAP A x d` says that $x, x + d, x + 2d$ all lie in `A`, where the common difference
$d$ is a nonzero vector in $\{0, 1\}^n \subset \mathbb{F}_3^n$. Since $d \ne 0$, the three points
are distinct.
-/
def IsRestrictedAP {n : ℕ} (A : Finset (𝔽₃ n)) (x d : 𝔽₃ n) : Prop :=
  d ≠ 0 ∧ (∀ i, d i = 0 ∨ d i = 1) ∧ x ∈ A ∧ x + d ∈ A ∧ x + 2 • d ∈ A

/--
`HasRestrictedAP A` says that `A` contains a 3-term progression whose common difference is a
nonzero vector in $\{0, 1\}^n$.
-/
def HasRestrictedAP {n : ℕ} (A : Finset (𝔽₃ n)) : Prop :=
  ∃ x d, IsRestrictedAP A x d

/--
`numRestrictedAPs A` is the number of pairs $(x, d)$ with $x \in \mathbb{F}_3^n$ and
$d \in \{0, 1\}^n \setminus \{0\}$ such that $x, x + d, x + 2d \in A$. There are
$3^n (2^n - 1)$ such pairs in all, which is about $6^n$.
-/
noncomputable def numRestrictedAPs {n : ℕ} (A : Finset (𝔽₃ n)) : ℕ :=
  Nat.card {p : 𝔽₃ n × 𝔽₃ n // IsRestrictedAP A p.1 p.2}

/--
`maxFree n` is the largest size of a set $A \subseteq \mathbb{F}_3^n$ with no 3-term progression
whose common difference is a nonzero vector in $\{0, 1\}^n$. The set of possible sizes is
nonempty (it contains $0$) and bounded by $3^n$, so the supremum is the maximum.
-/
noncomputable def maxFree (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset (𝔽₃ n), A.card = k ∧ ¬ HasRestrictedAP A}

/--
`IsSymmetric A` says that `A` is invariant under the action of the symmetric group $S_n$ on
$\mathbb{F}_3^n$ by permutation of the coordinates. Equivalently, whether $x \in A$ depends only
on the numbers of coordinates of $x$ equal to $0$, $1$ and $2$; this is the definition of a
symmetric set in [Hą20].
-/
def IsSymmetric {n : ℕ} (A : Finset (𝔽₃ n)) : Prop :=
  ∀ σ : Equiv.Perm (Fin n), ∀ x ∈ A, (fun i ↦ x (σ i)) ∈ A

/--
Suppose that $A \subset \mathbb{F}_3^n$ is a set of density $\alpha$. For fixed $\alpha$, must
$A$ contain $\gg_\alpha 6^n$ 3-term progressions with nonzero common difference in
$\{0, 1\}^n$?

A progression is counted as a pair $(x, d)$, see `numRestrictedAPs`. We read $\gg_\alpha 6^n$ as
at least $c(\alpha) 6^n$ for all $n \ge n_0(\alpha)$. A bound for all $n$ is false: for $n = 1$
the set $\{0, 1\}$ has density $2/3$ and contains no such progression.
-/
theorem _root_.eureka_green_17_parts_ii :
    ∀ α : ℝ, 0 < α → ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop, ∀ A : Finset (𝔽₃ n),
      α * 3 ^ n ≤ (A.card : ℝ) → c * 6 ^ n ≤ (numRestrictedAPs A : ℝ) := by
  sorry
