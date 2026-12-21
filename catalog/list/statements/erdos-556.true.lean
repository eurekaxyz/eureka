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

/-! Eureka open problem `erdos-556`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/ErdosProblems/556.lean` at 5f895c05f41b, theorem `erdos_556`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` and `import EurekaLib` replaces the project's imports.
`EurekaLib` is Formal Conjectures' own library of definitions, unchanged (sources sha256
803ddff7b21f6faca9a2785525c03cb952834f1d79184106f64f2d3124b1413e). -/

/-!
# Erdős Problem 556

A problem of Bondy and Erdős: for the cycle $C_n$ with $n \ge 4$, the $3$-colour Ramsey number
satisfies
$$R(C_n; 3) \le 4n - 3.$$
The triangle is excluded: $C_3 = K_3$ and $R(K_3; 3) = 17 > 9$ [Rad]. The bound is best possible for odd $n$, where equality is conjectured (and known for large odd
$n$). Łuczak proved the asymptotic bound $R(C_n; 3) \le (4 + o(1))n$, and $(3 + o(1))n$ for even
$n$; Kohayakawa, Simonovits and Skokan settled large odd $n$, and Benevides and Skokan large even
$n$, but the inequality for all $n$ remains open.

*References:*
- [erdosproblems.com/556](https://www.erdosproblems.com/556)
- [Er81] P. Erdős, *On the combinatorial problems which I would most like to see solved*,
  Combinatorica 1 (1981), 25-42.
- [Lu99] T. Łuczak, *$R(C_n, C_n, C_n) \le (4 + o(1))n$*, J. Combin. Theory Ser. B 75 (1999),
  174-187.
- [KSS05] Y. Kohayakawa, M. Simonovits, J. Skokan, *The 3-colored Ramsey number of odd cycles*,
  Proceedings of GRACO2005 (2005), 397-402.
- [BeSk09] F. S. Benevides, J. Skokan, *The 3-colored Ramsey number of even cycles*, J. Combin.
  Theory Ser. B 99 (2009), 690-708.
- [Rad] S. P. Radziszowski, *Small Ramsey Numbers*, Electron. J. Combin. Dynamic Survey DS1,
  revision 18, [p. 61](https://www.combinatorics.org/ojs/index.php/eljc/article/download/DS1/pdf/#page=61).
-/

section

open Filter

namespace Erdos556

open SimpleGraph

/--
Erdős Problem 556 (Bondy–Erdős): for all $n \ge 4$,
$$R(C_n; 3) \le 4n - 3.$$
The case $n = 3$ is excluded since $R(K_3; 3) = 17$.
-/
theorem _root_.eureka_erdos_556 (n : ℕ) (hn : 4 ≤ n) :
    multicolourRamsey (cycleGraph n) 3 ≤ 4 * n - 3 := by
  sorry
