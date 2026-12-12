/-
Copyright 2026 Alp Albayrak. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Nat.Totient

@[expose] public section

/-!
# Erdős Problem 418 (Browkin–Schinzel Noncototient Solution Variant)

The theorem statement is copied verbatim from
`FormalConjectures/ErdosProblems/418.lean` of
`google-deepmind/formal-conjectures` (`80b5e122847483703fb0590189ef3d101a9f1f76`).
-/

namespace Erdos418

/--
A solution to erdos_418 was shown by Browkin and Schinzel [BrSc95] by showing that any integer of
the form `2^(k + 1) * 509203` is not of the form `n - phi(n)`.
-/
theorem erdos_418.variants.soln :
    { 2 ^ (k + 1) * 509203 | k } ⊆ { (n - n.totient : ℕ) | n }ᶜ := by
  sorry

end Erdos418
