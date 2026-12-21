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

/-! Eureka open problem `arxiv-2605-14229-linearmultiplicityrulers`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2605.14229/LinearMultiplicityRulers.lean` at 5f895c05f41b, theorem `lm_diameter_attains_gap_bound`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Linear-multiplicity rulers

An LM ruler is a finite set of integer marks in which a positive difference $d$ occurs at most
$d-1$ times. Its diameter is at least the sum of the first $n-1$ entries of
$2,3,3,4,4,4,\ldots$, where $n$ is the number of marks. The open question asks whether this
integer lower bound is attained for every positive $n$.

*References:*
* A. Gupta and K. O'Bryant,
  [Optimal Diameters of High Multiplicity $g$-Golomb Rulers](https://arxiv.org/abs/2605.14229),
  version 2, Sections 5.1 and 7, Problem 7.
* [OEIS A392517](https://oeis.org/A392517).
-/

section

namespace Arxiv.«2605.14229»

/-- The number of representations of $d$ as a positive difference of marks of $A$. -/
def differenceCount (A : Finset ℕ) (d : ℕ) : ℕ :=
  (A.filter fun x => x + d ∈ A).card

/-- Every positive difference $d$ occurs at most $d-1$ times. -/
def IsLMRuler (A : Finset ℕ) : Prop :=
  ∀ d ∈ Finset.Icc 1 (A.sup id), differenceCount A d ≤ d - 1

instance (A : Finset ℕ) : Decidable (IsLMRuler A) := by
  unfold IsLMRuler
  infer_instance

/-- Sum the first $n-1$ entries in the gap list $2,3,3,4,4,4,\ldots$. -/
def gapLowerBound (n : ℕ) : ℕ :=
  (((List.range n).flatMap fun i => List.replicate (i + 1) (i + 2)).take (n - 1)).sum

/--
Is the integer adjacent-gap lower bound for an LM ruler attained for every positive number
of marks? The rulers are translated so that their least mark is zero.
-/
theorem _root_.eureka_arxiv_2605_14229_linearmultiplicityrulers :
    ∀ n : ℕ, 1 ≤ n → ∃ A : Finset ℕ,
      0 ∈ A ∧ A.card = n ∧ IsLMRuler A ∧ A.sup id = gapLowerBound n := by
  sorry
