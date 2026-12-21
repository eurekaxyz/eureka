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

/-! Eureka open problem `erdos-49`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/49.lean` at 5f895c05f41b, theorem `erdos_49.variants.primes_maximal`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Erdős Problem 49

*References:*
- [erdosproblems.com/49](https://www.erdosproblems.com/49)
- [Er95] Erdős, Paul, *Some of my favourite problems in number theory, combinatorics, and
  geometry*. Resenhas (1995), 165-186.
- [Er95c] Erdős, Paul, *Some problems in number theory*. Octogon Math. Mag. (1995), 3-5.
- [Ta24d] Tao, Terence, *Monotone nondecreasing sequences of the Euler totient function*.
  Matematica (2024), 793-820.
-/

section

open Filter Asymptotics

namespace Erdos49

/-- The largest size of a set $A\subseteq\{1,\ldots,N\}$ on which Euler's totient function is
strictly increasing. -/
noncomputable def f (N : ℕ) : ℕ :=
  sSup {k | ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ StrictMonoOn Nat.totient (A : Set ℕ) ∧
    A.card = k}

/-- The largest size of a set $A\subseteq\{1,\ldots,N\}$ on which Euler's totient function is
non-decreasing. -/
noncomputable def g (N : ℕ) : ℕ :=
  sSup {k | ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ MonotoneOn Nat.totient (A : Set ℕ) ∧
    A.card = k}

/-- Are the primes the largest possible example, i.e. is $f(N) = \pi(N)$ for all $N \geq 2$? -/
theorem _root_.eureka_erdos_49 :
    ∀ N : ℕ, 2 ≤ N → f N = Nat.primeCounting N := by
  sorry
