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

/-! Eureka open problem `wiki-postcorrespondenceproblem-pcp-three-decidable`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/PostCorrespondenceProblem.lean` at 5f895c05f41b, theorem `pcp_three_decidable`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Post correspondence problem for a fixed number of word pairs

Given two lists $(u_0, \dots, u_{n-1})$ and $(v_0, \dots, v_{n-1})$ of finite words over an
alphabet of cardinality $\ge 2$, the **Post correspondence problem** asks if some nonempty index
sequence $(i_1, \dots, i_m)$ satisfies $u_{i_1} \cdots u_{i_m} = v_{i_1} \cdots v_{i_m}$.
Any finite alphabet of size $\ge 2$ embeds into `{false, true}^*` via an injective monoid
morphism without changing the pair count $n$, so formalising over `List Bool` is equivalent to the
general multi-letter formulation.

Emil Post (1946) proved that the unrestricted problem is undecidable. Fixing the number $n$ of
word pairs, Ehrenfeucht, Karhumäki, and Rozenberg (1982) proved decidability for $n \le 2$, while
Turlough Neary (2015) proved undecidability for every $n \ge 5$. Decidability for $n = 3$ and for
$n = 4$ remains open.

*References:*
- [Wikipedia](https://en.wikipedia.org/wiki/Post_correspondence_problem)
- E. L. Post, *A variant of a recursively unsolvable problem*, Bull. Amer. Math. Soc. **52**
  (1946), 264–268.
- A. Ehrenfeucht, J. Karhumäki, and G. Rozenberg, *The (generalized) Post correspondence problem
  with lists consisting of two words is decidable*, Theoret. Comput. Sci. **21** (1982), 119–144.
- T. Neary, *Undecidability in binary tag systems and the Post correspondence problem for five
  pairs of words*, in *STACS 2015*, LIPIcs **30** (2015), 649–661.
-/

section

namespace PostCorrespondenceProblem

/-- A binary word-pair list `pairs` admits a correspondence match if some nonempty sequence of
valid tile indices produces equal top and bottom concatenations. -/
def HasPCPSolution (pairs : List (List Bool × List Bool)) : Prop :=
  ∃ idx : List ℕ, idx ≠ [] ∧ (∀ i ∈ idx, i < pairs.length) ∧
    (idx.flatMap fun i => (pairs.getD i ([], [])).1) =
      (idx.flatMap fun i => (pairs.getD i ([], [])).2)

/-- Instance predicate for the Post correspondence problem restricted to lists of `n` word
pairs. -/
def HasFixedSizePCPSolution (n : ℕ) (pairs : List (List Bool × List Bool)) : Prop :=
  pairs.length = n ∧ HasPCPSolution pairs

/-- The negation of `eureka_wiki_postcorrespondenceproblem_pcp_three_decidable`: settling the problem the other way. -/
theorem _root_.eureka_wiki_postcorrespondenceproblem_pcp_three_decidable_false :
    ¬ (ComputablePred (HasFixedSizePCPSolution 3)) := by
  sorry
