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

/-! Eureka open problem `wiki-flintcooksonhills`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Wikipedia/FlintCooksonHills.lean` at 5f895c05f41b, theorem `cookson_hills_series_converges`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# Convergence of the Flint Hills and Cookson Hills series

*References:*
- [Wikipedia: Examples of numerical series](https://en.wikipedia.org/wiki/Series_(mathematics)#Examples_of_numerical_series)
- [MathWorld: Flint Hills Series](https://mathworld.wolfram.com/FlintHillsSeries.html)
- [Ale11] Alekseyev, *On convergence of the Flint Hills series*.
  [arXiv:1104.5100](https://arxiv.org/abs/1104.5100)
- [Mei22] Meiburg, *Bounds on irrationality measures and the Flint-Hills series*.
  [arXiv:2208.13356](https://arxiv.org/abs/2208.13356)
- [MathWorld: Cookson Hills Series](https://mathworld.wolfram.com/CooksonHillsSeries.html)
- [OAI26] OpenAI, *The irrationality exponent of $\pi$ is 2*. OpenAI Math Release preprint (2026).
  https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/paper.pdf
-/

section

namespace FlintCooksonHills

/-- The negation of `eureka_wiki_flintcooksonhills`: settling the problem the other way. -/
theorem _root_.eureka_wiki_flintcooksonhills_false :
    ¬ (Summable (fun n : ℕ =>
      1 / ((((n + 1) : ℝ)^3) * (Real.cos (n + 1)^2)))) := by
  sorry
