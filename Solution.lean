module

public import Mathlib
public import Erdos338

/-!
# Solution Module for Erdős Problem 338 (`bounded_by_order`), HHP (2007) Conjecture 1, and Lower Bounds

Imports the complete self-contained proof development in `Erdos338`, which provides exact
implementations and zero-`sorry` proofs of all declarations listed in `Challenge.lean` and
`comparator.json`:

1. `Erdos338.SupportPeeling`: the six-line Support-Peeling Inequality
   `|S_h(A) ∩ [0, N]| ≤ 2^h |R_h(A) ∩ [0, N]|`, yielding the uniform lower density bound
   `underline{d}(R_h(A)) ≥ 2^{-h}` and the lifted finite-group density bound in `ZMod M`.
2. `Erdos338.FiniteKneser`: self-contained formalization of Kneser's Addition Theorem for finite
   abelian groups (following DeVos, `arXiv:1303.3539`) and its `s`-fold sumset corollary.
3. `Erdos338.UniformLocal`: finite-group disjoint-pairs counting, minimal coset representatives,
   and uniform finite-group completeness with an explicit pure-`ℕ` bound `H_local h` depending
   only on `h`.
4. `Erdos338.InfiniteKneser`: self-contained formalization of Kneser's 1953 Addition Theorem in
   `ℕ` (*Math. Z.* 58 (1953), 459–484) specialized to super-unit joint density (`3 * N`), yielding
   an infinite arithmetic progression in the iterated sumset.
5. `Erdos338.MainCore` and `Erdos338.Main`: uniform arithmetic progression avoiding arbitrary
   `b`-element subsets (tracking parameter dependence in Chen–Yang–Zhao `arXiv:2611.33191`,
   Lemma 4), assembling the proofs of `erdos_338.variants.bounded_by_order` and
   `hhp_2007_conjecture_1`.
6. `Erdos338.Records`: exact proofs of `basisOrder = 3, restrictedOrder = 7` for `A3` and
   `basisOrder = 4, restrictedOrder = 16` for `A4`.
-/
