# Browkin–Schinzel Noncototient Solution Variant (`Erdos418.erdos_418.variants.soln`), in Lean 4

This repository contains a machine-checked Lean 4 proof of `Erdos418.erdos_418.variants.soln` from [`FormalConjectures/ErdosProblems/418.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/418.lean) in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures):

- **`Erdos418.erdos_418.variants.soln`**: `{ 2 ^ (k + 1) * 509203 | k } ⊆ { (n - n.totient : ℕ) | n }ᶜ`, proving Browkin and Schinzel's (1995) theorem that every integer `2^(k + 1) * 509203` (`k ≥ 0`) is a noncototient.

The target theorem statement in `Challenge.lean` matches `FormalConjectures/ErdosProblems/418.lean` (`80b5e122847483703fb0590189ef3d101a9f1f76`) character-for-character.

## Proof overview

1. **Mod-24 Riesel covering system (`riesel_509203_not_prime`)**: Using the covering primes `{3, 5, 7, 13, 17, 241}` for `r mod 24`, every integer `2^r * 509203 - 1` (`r ≥ 1`) has a nontrivial divisor `p ≤ 241 < 1018405 ≤ 2^r * 509203 - 1` and is therefore composite.
2. **Parity and squarefree reduction (`eq_pow_two_mul_prime_of_mul`, `m_squarefree_of_eq`)**: Any putative solution `n - φ(n) = 2^(k+1) * 509203` forces `n = 2^a * m` with `a ≥ 1`, `m ≥ 3` odd, and `2 * m - φ(m) = 2^r * 509203` (`r ≥ 1`). Since `m` cannot be prime by the Riesel covering step, `m` must be composite, squarefree, and have `4 ∣ φ(m)`, forcing `r = 1` (`2 * m - φ(m) = 1018406`).
3. **Semiprime and multi-prime elimination (`no_two_primes_sol`, `no_squarefree_odd_sol`)**: Two-prime products reduce to `(p + 1)(q + 1) = 1018408 = 8 * 127301` (`127301` prime), yielding only composite candidates `254601 = 3 * 84867` and `127300 = 2 * 63650`. For `ω(m) ≥ 3`, all non-maximal prime factors are `≤ 577`, and a soundness-proved prefix pruning tree (`checkTree_sound`, `checkTree_root_true`) checked by Lean's kernel `decide` (zero `native_decide`) rules out all branches except `q ∈ {12419 = 11 * 1129, 9607 = 13 * 739}`, neither of which is prime.

## Layout

- `Challenge.lean`: verbatim target theorem statement with `sorry` and narrow `Mathlib.Data.Nat.Totient` import.
- `Solution.lean`: root solution module exporting the proved declaration.
- `Erdos418Soln/BrowkinSchinzel.lean`: full unconditional proof of `Erdos418.erdos_418.variants.soln` (finite arithmetic and covering checks use standard kernel `decide`; zero `native_decide`).
- `comparator.json`, `formalization.yaml`: [Palomar](https://palomar-registry.org/) configuration and v0.4 metadata.

## Checking

```text
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Built with Lean `v4.37.0-rc1` and Mathlib pinned in `lake-manifest.json`. The theorem depends only on the standard axioms `propext`, `Classical.choice`, and `Quot.sound`.

## Provenance and disclosure

All Lean source code was written by AI coding agents and mechanically checked by Lean, NanoDa, and `con-ron` via `lake comparator`; no human edited the Lean source or reviewed the proof line by line. Full provenance metadata is recorded in `formalization.yaml`.

Palomar submissions go through <https://submit.palomar-registry.org/>.

## References

- J. Browkin and A. Schinzel, *On integers not of the form `n - phi(n)`*, Colloquium Mathematicum 68 (1995), no. 1, 55–58, <https://eudml.org/doc/210323>.
