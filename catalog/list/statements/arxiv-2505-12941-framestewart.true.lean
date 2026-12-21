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

/-! Eureka open problem `arxiv-2505-12941-framestewart`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2505.12941/FrameStewart.lean` at 5f895c05f41b, theorem `frame_stewart`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The Frame–Stewart conjecture for the Tower of Hanoi

To transfer a tower of $n$ disks, the Frame–Stewart algorithm moves the top $t$ disks to
a spare peg, transfers the other $n-t$ disks using one fewer peg, then restores the top
$t$ disks on the target. The conjecture asserts that minimizing over these splits gives
the fewest moves among all legal transfers.

* Abhiram Menon, *On the Optimal General Solution to the Multi-Peg Tower of Hanoi*,
  [arXiv:2505.12941](https://arxiv.org/abs/2505.12941), §2, Definitions 1 and 2 and equation (1).
-/

section

namespace Arxiv.«2505.12941»

/-- A configuration gives each disk's peg, with disks indexed from smallest to largest.
Exactly one disk changes pegs, and no smaller disk occupies either peg before the move. -/
def LegalMove {n p : ℕ} (x y : Fin n → Fin p) : Prop :=
  ∃ d : Fin n, x d ≠ y d ∧ (∀ i, i ≠ d → x i = y i) ∧
    ∀ i, i < d → x i ≠ x d ∧ x i ≠ y d

/-- Possible lengths of legal transfers of a full tower from peg $s$ to peg $t$. -/
def transferLengths {p : ℕ} (n : ℕ) (s t : Fin p) : Set ℕ :=
  {m | ∃ path : Fin (m + 1) → Fin n → Fin p,
    path 0 = (fun _ ↦ s) ∧ path (Fin.last m) = (fun _ ↦ t) ∧
    ∀ i : Fin m, LegalMove (path i.castSucc) (path i.succ)}

/-- The Frame–Stewart recurrence. For $n=k+2$, index $i$ represents the split $t=i+1$.
The three-peg formula also supplies a value outside the domain $p\ge 3$. -/
def frameStewart : ℕ → ℕ → ℕ
  | _, 0 => 0
  | _, 1 => 1
  | p, k + 2 =>
    if p ≤ 3 then 2 ^ (k + 2) - 1
    else (Finset.univ : Finset (Fin (k + 1))).inf' Finset.univ_nonempty fun i ↦
      2 * frameStewart p (i.val + 1) + frameStewart (p - 1) (k + 1 - i.val)
termination_by _ n => n
decreasing_by all_goals omega

/-- **Frame–Stewart conjecture.** With $p\ge 3$ pegs and $n\ge 1$ disks, the Frame–Stewart
recurrence gives the minimum length of a legal transfer between distinct pegs. -/
theorem _root_.eureka_arxiv_2505_12941_framestewart (p n : ℕ) (hp : 3 ≤ p) (hn : 1 ≤ n) (s t : Fin p) (hst : s ≠ t) :
    IsLeast (transferLengths n s t) (frameStewart p n) := by
  sorry
