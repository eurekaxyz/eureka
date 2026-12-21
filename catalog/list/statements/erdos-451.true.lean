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

/-! Eureka open problem `erdos-451`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/451.lean` at 5f895c05f41b, theorem `erdos_451.upper_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 451

*References:*
- [erdosproblems.com/451](https://www.erdosproblems.com/451)
- [Er79d] Erdős, P., *Some unconventional problems in number theory*.
  Acta Math. Acad. Sci. Hungar. (1979), 71–80.
- [vDTa26] van Doorn, W. and Tang, Q., *Consecutive integers free of certain prime factors*.
  [arXiv:2606.19863](https://arxiv.org/abs/2606.19863) (2026).
-/

section

namespace Erdos451


/-- Exactly the primes in the strict interval `(k, 2*k)`. -/
def primeWindow (k : ℕ) : Finset ℕ :=
  (Finset.Ioo k (2 * k)).filter Nat.Prime

@[simp]
theorem mem_primeWindow {k p : ℕ} :
    p ∈ primeWindow k ↔ k < p ∧ p < 2 * k ∧ p.Prime := by
  simp [primeWindow, and_assoc]

/-- The product $\prod_{1\le i\le k}(n-i)$. -/
def block (k n : ℕ) : ℕ := ∏ i ∈ Finset.Icc 1 k, (n - i)

/-- $n>2k$, and no prime in $(k,2k)$ divides the product of $n-1,\ldots,n-k$. -/
def Admissible (k n : ℕ) : Prop :=
  2 * k < n ∧ ∀ p ∈ primeWindow k, ¬ p ∣ block k n

instance (k n : ℕ) : Decidable (Admissible k n) :=
  inferInstanceAs (Decidable (2 * k < n ∧ ∀ p ∈ primeWindow k, ¬ p ∣ block k n))

/-- The product of the forbidden primes; the empty product is one. -/
def primeProduct (k : ℕ) : ℕ := ∏ p ∈ primeWindow k, p

theorem primeProduct_pos (k : ℕ) : 0 < primeProduct k := by
  apply Finset.prod_pos
  intro p hp
  exact (mem_primeWindow.mp hp).2.2.pos

theorem prime_dvd_primeProduct {k p : ℕ} (hp : p ∈ primeWindow k) :
    p ∣ primeProduct k := Finset.dvd_prod_of_mem id hp

theorem prime_dvd_block_iff {k n p : ℕ} (hp : p.Prime) :
    p ∣ block k n ↔ ∃ i ∈ Finset.Icc 1 k, p ∣ n - i := by
  exact (Nat.prime_iff.mp hp).dvd_finsetProd_iff _

/-- Any multiple of all forbidden primes lying above `2*k` is admissible. -/
theorem admissible_of_multiple {k n : ℕ} (hn : 2 * k < n)
    (hm : primeProduct k ∣ n) : Admissible k n := by
  refine ⟨hn, ?_⟩
  intro p hp hbad
  have hkp := (mem_primeWindow.mp hp).1
  have hprime := (mem_primeWindow.mp hp).2.2
  obtain ⟨i, hi, hpi⟩ := (prime_dvd_block_iff hprime).mp hbad
  obtain ⟨hi1, hik⟩ := Finset.mem_Icc.mp hi
  have hpn : p ∣ n := (prime_dvd_primeProduct hp).trans hm
  have hle : i ≤ n := by omega
  have hd : p ∣ i := (Nat.dvd_sub_iff_right hle hpn).mp hpi
  have := Nat.le_of_dvd (by omega : 0 < i) hd
  omega

/-- A witness valid even for the small values where `primeProduct k ≤ 2*k`. -/
theorem admissible_witness (k : ℕ) :
    Admissible k ((2 * k + 1) * primeProduct k) := by
  apply admissible_of_multiple
  · have := primeProduct_pos k
    nlinarith
  · exact dvd_mul_left _ _

theorem exists_admissible (k : ℕ) : ∃ n, Admissible k n :=
  ⟨_, admissible_witness k⟩

/-- The least admissible integer $n_k$, extended to $k=0$. -/
def least (k : ℕ) : ℕ := Nat.find (exists_admissible k)

/--
In [Er79d] Erdős writes that probably $n_k<e^{o(k)}$.
Equivalently, for every $\epsilon>0$, we have $n_k<e^{\epsilon k}$ for all
sufficiently large $k$.
-/
theorem _root_.eureka_erdos_451 :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
    (least k : ℝ) < Real.exp (ε * (k : ℝ)) := by
  sorry
