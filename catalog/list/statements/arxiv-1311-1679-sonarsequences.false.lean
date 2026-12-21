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

/-! Eureka open problem `arxiv-1311-1679-sonarsequences`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/1311.1679/SonarSequences.lean` at 5f895c05f41b, theorem `sonar_sequence_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Sonar sequences on $m$ symbols

A sonar sequence has distinct integer differences at each fixed positive lag. The same symbol
may appear more than once. Ruiz, Trujillo and Caicedo conjecture that the maximum length $G(m)$
of a sonar sequence on $m$ symbols satisfies $G(m) \ge m$ for every positive integer $m$.
Any prefix of a sonar sequence is a sonar sequence, so it suffices to ask for length $m$.

*Reference:* D. F. Ruiz, C. A. Trujillo and Y. Caicedo,
[New Constructions of Sonar Sequences](https://arxiv.org/abs/1311.1679),
equation (1) and Section 4, Problem 1.
-/

section

namespace Arxiv.«1311.1679»

/-- The lag and signed change in symbol from position $i$ to position $j$. -/
def displacement {m n : ℕ} (f : Fin n → Fin m) (i j : Fin n) : ℤ × ℤ :=
  ((j.val : ℤ) - i.val, ((f j).val : ℤ) - (f i).val)

/-- At any fixed positive lag the signed symbol differences are pairwise distinct. -/
def IsSonarSequence {m n : ℕ} (f : Fin n → Fin m) : Prop :=
  ∀ i j k l : Fin n, i < j → k < l →
    displacement f i j = displacement f k l → i = k ∧ j = l

instance {m n : ℕ} (f : Fin n → Fin m) : Decidable (IsSonarSequence f) := by
  unfold IsSonarSequence
  infer_instance

/-- The negation of `eureka_arxiv_1311_1679_sonarsequences`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_1311_1679_sonarsequences_false :
    ¬ (∀ (m : ℕ) (hm : 0 < m), ∃ f : Fin m → Fin m, IsSonarSequence f) := by
  sorry
