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

/-! Eureka open problem `arxiv-2610-19597-erdosodlyzkosarkozy`.
Adapted from Formal Conjectures (google-deepmind/formal-conjectures, Apache-2.0),
`FormalConjectures/Arxiv/2610.19597/ErdosOdlyzkoSarkozy.lean` at 5f895c05f41b, theorem `erdos_odlyzko_sarkozy`: the other theorems of the file and the project's own
attributes are removed, and `import Mathlib` replaces the project's imports. -/

/-!
# The Erdős–Odlyzko–Sárközy conjecture on products of two primes

Erdős, Odlyzko and Sárközy conjectured that for all large $q$, every reduced residue class modulo
$q$ contains a product of two primes that do not exceed $q$.

Matomäki and Teräväinen showed that for each $\varepsilon > 0$ and all sufficiently large $q$, at
least $(2/3 - \varepsilon) \varphi(q)$ reduced residue classes contain a product of two primes at
most $q$, so the proportion of such classes is at least $2/3 - \varepsilon$. They also showed that
products of three primes $\le q$ reach every reduced class for all large cube-free $q$. Klurman,
Mangerel and Teräväinen showed that three primes suffice when $q$ is sufficiently smooth. The paper
below studies moduli that are powers of a fixed prime and shows that the third prime can be taken
subpolynomially small. The binary conjecture itself remains open.

*Reference:* [arxiv/2610.19597](https://arxiv.org/abs/2610.19597)
**On the Erdős–Odlyzko–Sárközy conjecture for prime-power moduli**
by *William Banks and Igor E. Shparlinski*
-/

section

namespace Arxiv.«2610.19597»

/--
**Erdős–Odlyzko–Sárközy conjecture.** For all sufficiently large $q$, every reduced residue class
modulo $q$ contains a product of two primes $\ell_1, \ell_2 \le q$.
-/
theorem _root_.eureka_arxiv_2610_19597_erdosodlyzkosarkozy :
    ∃ Q : ℕ, ∀ q : ℕ, Q ≤ q → ∀ a : (ZMod q)ˣ,
      ∃ ℓ₁ ℓ₂ : ℕ, ℓ₁.Prime ∧ ℓ₂.Prime ∧ ℓ₁ ≤ q ∧ ℓ₂ ≤ q ∧ ((ℓ₁ * ℓ₂ : ℕ) : ZMod q) = a := by
  sorry
