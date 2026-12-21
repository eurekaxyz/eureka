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

/-! Eureka open problem `arxiv-1602-03722-binarygolaylengths`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1602.03722/BinaryGolayLengths.lean` at 5f895c05f41b, theorem `binary_golay_other_lengths`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Binary Golay pair lengths

A binary Golay pair consists of two equal-length sequences with entries $\pm 1$ whose
nontrivial aperiodic autocorrelations cancel. Such pairs are known at every length
$2^a 10^b 26^c$, where $a,b,c$ are nonnegative integers. The open question asks whether
any other positive length occurs.

*References:*
* K.-U. Schmidt, [Sequences with small correlation](https://doi.org/10.1007/s10623-015-0154-7),
  *Designs, Codes and Cryptography* **78** (2016), 237–267, Question 5.2.4.
* [Author's text](https://arxiv.org/abs/1602.03722)
* [OEIS A036975](https://oeis.org/A036975)
-/

section

namespace Arxiv.«1602.03722»

/-- The aperiodic autocorrelation at lag $k$. -/
def aperiodicAutocorrelation (a : List ℤ) (k : ℕ) : ℤ :=
  (List.zipWith (· * ·) a (a.drop k)).sum

/-- A binary sequence has entries in $\{-1,1\}$. -/
def IsBinarySequence (a : List ℤ) : Prop :=
  ∀ x ∈ a, x = 1 ∨ x = -1

/-- A positive-length binary pair whose autocorrelations cancel at every nonzero lag. -/
def IsBinaryGolayPair (a b : List ℤ) : Prop :=
  0 < a.length ∧ a.length = b.length ∧ IsBinarySequence a ∧ IsBinarySequence b ∧
    ∀ k ∈ Finset.Ico 1 a.length,
      aperiodicAutocorrelation a k + aperiodicAutocorrelation b k = 0

instance (a b : List ℤ) : Decidable (IsBinaryGolayPair a b) := by
  unfold IsBinaryGolayPair IsBinarySequence
  infer_instance

/-- The multiplicative family of known binary Golay pair lengths. -/
def KnownLength (n : ℕ) : Prop :=
  ∃ a b c : ℕ, n = 2 ^ a * 10 ^ b * 26 ^ c

/--
Is there a binary Golay pair whose length is outside the family $2^a10^b26^c$?
This is Question 5.2.4 of Schmidt's survey.
-/
theorem _root_.eureka_arxiv_1602_03722_binarygolaylengths :
    ∃ a b : List ℤ, IsBinaryGolayPair a b ∧ ¬ KnownLength a.length := by
  sorry
