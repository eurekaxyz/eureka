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

/-! Eureka open problem `paper-cubicalgridtriangles`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Paper/CubicalGridTriangles.lean` at 5f895c05f41b, theorem `normalized_count_has_limit`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# A limit for the number of triangle shapes in a cubical grid

Let $a(n)$ count congruence classes of nondegenerate triangles with vertices in
$\{0,\ldots,n\}^3$. Congruence is ordinary Euclidean congruence. Huber proves that
$a(n)=\Theta(n^6/\sqrt{\log n})$ and asks whether the normalized count has a limit.

The finite encoding below is the paper's exact formula: each coordinate contributes a
triple of squared lengths, and three such contributions are added. Sorting identifies
triangles with the same side lengths, and a strict Heron-polynomial inequality removes
degenerate triangles.

*References:*
* F. Huber,
  [Congruence Classes of Triangles in a Cubical Grid](https://zenodo.org/records/23158188),
  version 2.0, October 5, 2026, exact encoding theorem and Perspective section.
* [OEIS A400001](https://oeis.org/A400001), formerly A400663.
-/

section

namespace CubicalGridTriangles

open Filter
open scoped Topology

/-- A triple of squared side lengths, with integer arithmetic for the Heron polynomial. -/
abbrev SquaredLengths := ℤ × ℤ × ℤ

/-- Distinct contributions of one coordinate to the three squared side lengths. -/
def coordinateContributions (n : ℕ) : List SquaredLengths :=
  ((List.range (n + 1)).flatMap fun a =>
    (List.range (n + 1)).flatMap fun b =>
      (List.range (n + 1)).map fun c =>
        (((b : ℤ) - a) ^ 2, ((c : ℤ) - a) ^ 2, ((b : ℤ) - c) ^ 2)).dedup

/-- Sixteen times the squared area, expressed in squared side lengths. -/
def heronPolynomial (t : SquaredLengths) : ℤ :=
  2 * (t.1 * t.2.1 + t.1 * t.2.2 + t.2.1 * t.2.2) -
    t.1 ^ 2 - t.2.1 ^ 2 - t.2.2 ^ 2

/-- A congruence class is recorded by its three squared side lengths in increasing order. -/
def sortedLengths (t : SquaredLengths) : List ℤ :=
  let lo := min t.1 t.2.1
  let hi := max t.1 t.2.1
  [min lo t.2.2, max lo (min hi t.2.2), max hi t.2.2]

/-- Pair sums with repetition, listing each unordered choice of positions once. -/
def pairSums : List SquaredLengths → List SquaredLengths
  | [] => []
  | x :: xs => ((x :: xs).map fun y => x + y) ++ pairSums xs

/-- Triple sums with repetition, listing each unordered choice of positions once. -/
def tripleSums : List SquaredLengths → List SquaredLengths
  | [] => []
  | x :: xs => ((pairSums (x :: xs)).map fun y => x + y) ++ tripleSums xs

/-- The squared-length triples of nondegenerate triangle shapes in the cubical grid. -/
def triangleClasses (n : ℕ) : Finset (List ℤ) :=
  (((tripleSums (coordinateContributions n)).filter fun t =>
      0 < heronPolynomial t).map sortedLengths).toFinset

/-- The number of congruence classes, with the official index starting at zero. -/
def a (n : ℕ) : ℕ := (triangleClasses n).card

/--
Huber asks: "It is natural to ask whether" $a(n)\sqrt{\log n}/n^6$ "has a limit."
Does this normalized number of congruence classes converge to a finite real number?
-/
theorem _root_.eureka_paper_cubicalgridtriangles :
    ∃ L : ℝ, Tendsto (fun n : ℕ =>
      (a n : ℝ) * Real.sqrt (Real.log (n : ℝ)) / (n : ℝ) ^ 6) atTop (𝓝 L) := by
  sorry
