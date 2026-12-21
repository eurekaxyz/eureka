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

/-! Eureka open problem `erdos-472`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/472.lean` at 5f895c05f41b, theorem `erdos_472`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 472

*References:*
- [erdosproblems.com/472](https://www.erdosproblems.com/472)
- [ErGr80] Erdős, P. and Graham, R., *Old and new problems and results in combinatorial
  number theory*, Monographies de L'Enseignement Mathématique (1980), p.94.
-/

section

namespace Erdos472

/-- Allowed partner indices at stage `k`. Inclusive history permits the current term. -/
def Allowed (includeLast : Bool) (i k : ℕ) : Prop :=
  if includeLast then i ≤ k else i < k

/-- A prime of the form $q_k + q_i - 1$ for an allowed historical index $i$. -/
def Candidate (includeLast : Bool) (q : ℕ → ℕ) (k p : ℕ) : Prop :=
  Nat.Prime p ∧ ∃ i, Allowed includeLast i k ∧ p = q k + q i - 1

/-- The next term is the least prime candidate. -/
def GreedyStep (includeLast : Bool) (q : ℕ → ℕ) (k : ℕ) : Prop :=
  Candidate includeLast q k (q (k + 1)) ∧
    ∀ p, Candidate includeLast q k p → q (k + 1) ≤ p

/-- An infinite increasing prime sequence extending a nonempty seed of length $m$.
Indices start at zero, so the first extension is at stage $m-1$. -/
def InfiniteOrbit (includeLast : Bool) (m : ℕ) (q : ℕ → ℕ) : Prop :=
  0 < m ∧ StrictMono q ∧ (∀ k, Nat.Prime (q k)) ∧
    ∀ k, m ≤ k + 1 → GreedyStep includeLast q k

/--
Given some initial finite sequence of primes $q_1<\cdots<q_m$ extend it so that $q_{n+1}$ is the
smallest prime of the form $q_n+q_i-1$ for $n\geq m$. Is there an initial starting sequence so
that the resulting sequence is infinite?

A problem of Ulam [ErGr80, p.94]. The book restricts the partner to $1\leq i<n$.
-/
theorem _root_.eureka_erdos_472 :
    ∃ m, ∃ q : ℕ → ℕ, InfiniteOrbit false m q := by
  sorry
