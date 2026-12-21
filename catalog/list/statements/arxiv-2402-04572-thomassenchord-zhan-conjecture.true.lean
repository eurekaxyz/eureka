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

/-! Eureka open problem `arxiv-2402-04572-thomassenchord-zhan-conjecture`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2402.04572/ThomassenChord.lean` at 5f895c05f41b, theorem `zhan_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Thomassen's chord conjecture and Zhan's bound vertex conjecture

Thomassen conjectured in 1976 that every longest cycle in a 3-connected graph has a chord. Harvey
asked the same for 2-connected graphs of minimum degree at least 3, which implies Thomassen's
conjecture. Zhan proposes a stronger statement about longest paths: in a `k`-connected graph with
`k ≥ 2`, a longest path between two vertices has `k - 1` internal vertices all of whose neighbors
lie on the path. For `k = 2` and adjacent endpoints on a longest cycle, this gives Harvey's
conjecture.

Thomassen proved his conjecture for cubic graphs, and Zhan's conjecture was checked by computer
for all graphs of order at most `10`.

*Reference:* [A conjecture implying Thomassen's chord conjecture in graph theory](https://arxiv.org/abs/2402.04572)

**A conjecture implying Thomassen's chord conjecture in graph theory**
by *Xingzhi Zhan*
-/

section

open SimpleGraph

namespace Arxiv.«2402.04572»

/-- **Zhan's conjecture**: let `G` be `k`-connected with `k ≥ 2` and let `x ≠ y` be vertices. Every
longest `(x, y)`-path `P` contains at least `k - 1` internal vertices `v` all of whose neighbors lie
on `P`. It implies Harvey's conjecture, and hence Thomassen's. -/
theorem _root_.eureka_arxiv_2402_04572_thomassenchord_zhan_conjecture {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ) (hk : 2 ≤ k) (hG : IsKConnected G k) {x y : V} (hxy : x ≠ y) (P : G.Walk x y) (hP : P.IsPath) (hmax : ∀ Q : G.Walk x y, Q.IsPath → Q.length ≤ P.length) :
    k - 1 ≤ {v | v ∈ P.support ∧ v ≠ x ∧ v ≠ y ∧ ∀ w, G.Adj v w → w ∈ P.support}.ncard := by
  sorry
