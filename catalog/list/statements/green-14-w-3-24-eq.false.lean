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

/-! Eureka open problem `green-14-w-3-24-eq`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/GreensOpenProblems/14.lean` at 5f895c05f41b, theorem `W_3_24_eq`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Ben Green's Open Problem 14

*References:*
- [Gr24] [Green, Ben. "100 open problems." (2024).](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.14)
- [AKS14] Ahmed, Tanbir, Oliver Kullmann, and Hunter Snevily. "On the van der Waerden numbers
  w (2; 3, t)." Discrete Applied Mathematics 174 (2014): 27-51.
- [KeMe23] Kelley, Zander, and Raghu Meka. "Strong bounds for 3-progressions." 2023 IEEE 64th
  Annual Symposium on Foundations of Computer Science (FOCS). IEEE, 2023.
- [Hu22] Hunter, Zach. "Improved lower bounds for van der Waerden numbers." Combinatorica 42.
  Suppl 2 (2022): 1231-1252.
- [Gr21] Green, Ben. "New lower bounds for van der Waerden numbers." Forum of Mathematics,
  Pi. Vol. 10. Cambridge University Press, 2022.
- [Sc20] Schoen, Tomasz. "A subexponential upper bound for van der Waerden numbers W (3, k)."
  arXiv preprint arXiv:2006.02877 (2020).
- [BLR08] Brown, Tom, Bruce M. Landman, and Aaron Robertson. "Bounds on some van der Waerden
  numbers." Journal of Combinatorial Theory, Series A 115.7 (2008): 1304-1309.
- [LiSh10] Li, Yusheng, and Jinlong Shu. "A lower bound for off-diagonal van der Waerden numbers."
  Advances in Applied Mathematics 44.3 (2010): 243-247.
- [Ko15] Kouril, Michal. "Leveraging FPGA clusters for SAT computations." Parallel Computing:
  On the Road to Exascale (2015): 525-532.
- [CCH23] Chowdhury, Md Solimul, Cayden R. Codel, and Marijn J. H. Heule. "A linear weight
  transfer rule for local search." NASA Formal Methods (NFM 2023), Springer (2023).
-/

section

open Filter Set Topology

namespace Green14

/--
The set of natural numbers $N$ such that any 2-coloring of ${1, ..., N}$ contains a monochromatic
arithmetic progression of length $k$ (color 0) or length $r$ (color 1).
-/
def mixedMonoAPGuaranteeSet (k r : ℕ) : Set ℕ :=
  { N | ∀ coloring : Icc 1 N → Fin 2,
    (∃ s : Finset (Icc 1 N), ({(s' : ℕ) | s' ∈ s}).IsAPOfLength k ∧ ∀ x ∈ s, coloring x = 0) ∨
    (∃ s : Finset (Icc 1 N), ({(s' : ℕ) | s' ∈ s}).IsAPOfLength r ∧ ∀ x ∈ s, coloring x = 1) }

/--
We define the 2-colour van der Waerden numbers $W(k, r)$ to be the least quantities such that if
$\{1, ... , W(k, r)\}$ is coloured red and blue then there is either a red $k$-term progression
or a blue $r$-term progression.
-/
noncomputable def W (k r : ℕ) : ℕ := sInf (mixedMonoAPGuaranteeSet k r)

-- Known exact values for `W(3,r)` from [AKS14].
-- Lower bounds for W(3,r) from [AKS14, Table 2], established by the good partitions
-- (certificates) in [AKS14, Appendix A]; [AKS14] conjectures these bounds to be exact.

/-- The negation of `eureka_green_14_w_3_24_eq`: settling the problem the other way. -/
theorem _root_.eureka_green_14_w_3_24_eq_false :
    ¬ (W 3 24 = 593) := by
  sorry
