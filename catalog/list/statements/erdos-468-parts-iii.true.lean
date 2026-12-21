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
import EurekaLib

set_option autoImplicit false

/-! Eureka open problem `erdos-468-parts-iii`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/468.lean` at 5f895c05f41b, theorem `erdos_468.parts.iii`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 468

*References:*
- [erdosproblems.com/468](https://www.erdosproblems.com/468)
- [ErGr80] P. Erdős and R. L. Graham, *Old and New Problems and Results in Combinatorial
  Number Theory*, Monogr. Enseign. Math. 28 (1980), p. 93.
-/

section

namespace Erdos468

/-- The divisors of $n$ satisfying $1 < d \leq t$. -/
def initialDivisors (n t : ℕ) : Finset ℕ :=
  n.divisors.filter (fun d => 1 < d ∧ d ≤ t)

/-- The sum of all nonunit divisors of $n$ through $t$. -/
def prefixSum (n t : ℕ) : ℕ := ∑ d ∈ initialDivisors n t, d

/-- The nonempty initial sums of the increasing list of divisors of $n$ greater than $1$.
The divisor $n$ is included. -/
def D (n : ℕ) : Finset ℕ :=
  (n.divisors.filter (fun d => 1 < d)).image (prefixSum n)

/-- All values occurring at an index smaller than $n$. -/
def earlierValues (n : ℕ) : Finset ℕ := (Finset.range n).biUnion D

/-- The values occurring for the first time at index $n$. -/
def newValues (n : ℕ) : Finset ℕ := D n \ earlierValues n

/-- The size of $D_n \setminus \bigcup_{m<n} D_m$. -/
def newCount (n : ℕ) : ℕ := (newValues n).card

/-- A value is representable if it belongs to some $D_n$. -/
def Representable (N : ℕ) : Prop := ∃ n : ℕ, N ∈ D n

/-- The least index at which a representable value occurs.
A proof of representability is required because some values have no preimage. -/
noncomputable def f (N : ℕ) (h : Representable N) : ℕ := Nat.find h

/-- There is a preimage of $N$ at most $\varepsilon N$. -/
def SmallWitness (N : ℕ) (ε : ℝ) : Prop :=
  ∃ n : ℕ, N ∈ D n ∧ (n : ℝ) ≤ ε * (N : ℝ)

/-- Perhaps just for almost all $N$?

This asks whether $f(N)=o(N)$ outside a single exceptional set of natural density zero. -/
theorem _root_.eureka_erdos_468_parts_iii :
    ∃ E : Set ℕ, E.HasDensity 0 ∧
      ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, 2 ≤ N₀ ∧
        ∀ N : ℕ, N₀ ≤ N → N ∉ E → SmallWitness N ε := by
  sorry
