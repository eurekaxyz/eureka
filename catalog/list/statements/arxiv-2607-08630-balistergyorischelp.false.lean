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

/-! Eureka open problem `arxiv-2607-08630-balistergyorischelp`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2607.08630/BalisterGyoriSchelp.lean` at 5f895c05f41b, theorem `balister_gyori_schelp_conjecture`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# The Balister–Győri–Schelp conjecture

*References:*
- [Perfect Matchings with Prescribed Differences Beyond Hall: The Two-Hole Problem](https://arxiv.org/abs/2607.08630)
  by *Aryeh Lev Zabokritskiy (Yohananov)* (2026)
- [Coloring vertices and edges of a graph by nonempty subsets of a set](https://doi.org/10.1016/j.ejc.2010.11.008)
  by *P. N. Balister, E. Győri, and R. H. Schelp*, European Journal of Combinatorics 32(4),
  533–537 (2011)
-/

section

namespace Arxiv.«2607.08630»

/-- The negation of `eureka_arxiv_2607_08630_balistergyorischelp`: settling the problem the other way. -/
theorem _root_.eureka_arxiv_2607_08630_balistergyorischelp_false :
    ¬ (∀ (s : ℕ) (hs : 2 ≤ s) (v : Fin (2 ^ (s - 1)) → 𝔽₂ s) (hv_nonzero : ∀ i, v i ≠ 0) (hv_sum : ∑ i, v i = 0), ∃ e : Fin (2 ^ (s - 1)) × Fin 2 ≃ 𝔽₂ s,
      ∀ i, e (i, 0) + e (i, 1) = v i) := by
  sorry
