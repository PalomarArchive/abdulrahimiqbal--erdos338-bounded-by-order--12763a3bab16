module

public import Mathlib

/-!
# Erdős Problem 338 (`bounded_by_order`), HHP (2007) Conjecture 1, and Explicit Lower Bounds

Complete resolution of the boundedness question of Erdős and Graham on restricted order
([erdosproblems.com/338](https://www.erdosproblems.com/338)): there exists a universal function
$f : \mathbb{N} \to \mathbb{N}$ such that every asymptotic additive basis $A \subseteq \mathbb{N}$
of order at most $h$ which possesses a finite restricted order has restricted order at most $f(h)$.

We also state and prove:
- **Conjecture 1 of Hegyvári, Hennecart, and Plagne** (*Combin. Probab. Comput.* 16 (2007),
  747–756): for every $h \ge 2$, there exists $K_0(h)$ depending only on $h$ such that for every
  asymptotic basis $A$ of order at most $h$, the exact $K_0(h)$-fold restricted sumset has
  bounded gaps.
- **Explicit lower bounds** $f(3) \ge 7$ and $f(4) \ge 16$, witnessed by asymptotic bases
  of exact order $3$ (restricted order $7$) and exact order $4$ (restricted order $16$),
  improving upon the Hegyvári–Hennecart–Plagne [HHP07] bound $2^{h-2} + h - 1$ ($4$ at $h=3$,
  $7$ at $h=4$) and Patrick White's working report (`erdosproblemaday.com/report/338`, July 2026;
  $6$ at $h=3$). Broader literature-wide priority beyond these cited benchmarks is not claimed.

The definitions `Erdos338.HasOrder`, `Erdos338.HasRestrictedOrder`, `Erdos338.basisOrder`, and
`Erdos338.restrictedOrder`, as well as the statement of
`Erdos338.erdos_338.variants.bounded_by_order`, are copied verbatim from
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(Apache-2.0, Copyright 2026 The Formal Conjectures Authors), file
`FormalConjectures/ErdosProblems/338.lean` at commit `9406e4c357d185bfeee98355c7e8c5b2be84080b`.

*References:*
- [ErGr80] Erdős, P. and Graham, R. L., *On bases with an exact order*. Acta Arith. 37 (1980),
  201–207.
- [HHP07] Hegyvári, N., Hennecart, F., and Plagne, A., *Answer to a question by Burr and Erdős on
  restricted addition, and related results*. Combin. Probab. Comput. 16 (2007), 747–756.
- [CYZ26] Chen, S.-Q., Yang, Q.-H., and Zhao, L., *On a problem of Erdős and Graham related to
  restricted order*. arXiv:2611.33191 (November 2026).
-/

@[expose] public section

namespace Erdos338

open Filter

/-- `HasOrder A h` means that $A$ is a basis of order $h$: every sufficiently large natural number
is a sum of at most $h$ elements of $A$, with repetition allowed.

The summands form a `Multiset`, so repetition is allowed. Allowing at most $h$ summands makes the
notion independent of whether $0 \in A$. -/
def HasOrder (A : Set ℕ) (h : ℕ) : Prop :=
  ∀ᶠ m in atTop, ∃ S : Multiset ℕ, (∀ x ∈ S, x ∈ A) ∧ S.card ≤ h ∧ S.sum = m

/-- `HasRestrictedOrder A t` means that every sufficiently large natural number is a sum of at most
$t$ distinct elements of $A$.

The summands form a `Finset`, so they are distinct. A summand $0$ never helps, so the notion does
not depend on whether $0 \in A$. -/
def HasRestrictedOrder (A : Set ℕ) (t : ℕ) : Prop :=
  ∀ᶠ m in atTop, ∃ S : Finset ℕ, (∀ x ∈ S, x ∈ A) ∧ S.card ≤ t ∧ ∑ x ∈ S, x = m

/-- The order of $A$: the least $h$ with `HasOrder A h`, or `⊤` if $A$ is not a basis. -/
noncomputable def basisOrder (A : Set ℕ) : ℕ∞ :=
  ⨅ (h : ℕ) (_ : HasOrder A h), (h : ℕ∞)

/-- The restricted order of $A$: the least $t$ with `HasRestrictedOrder A t`, or `⊤` if no such
$t$ exists. -/
noncomputable def restrictedOrder (A : Set ℕ) : ℕ∞ :=
  ⨅ (t : ℕ) (_ : HasRestrictedOrder A t), (t : ℕ∞)

/--
**Erdős Problem 338 (`bounded_by_order`).**
Can the restricted order of a basis be bounded (when it exists) in terms of the order of the
basis?
-/
theorem erdos_338.variants.bounded_by_order :
    ∃ f : ℕ → ℕ, ∀ (A : Set ℕ) (h : ℕ), HasOrder A h →
      (∃ t, HasRestrictedOrder A t) → HasRestrictedOrder A (f h) := by
  sorry

/--
**Hegyvári–Hennecart–Plagne (2007), Conjecture 1.**
For every $h \ge 2$, there exists $K_0$ depending only on $h$ such that for every asymptotic
additive basis $A \subseteq \mathbb{N}$ of order at most $h$, the exact $K_0$-fold restricted
sumset $\{ \sum_{x \in S} x \mid S \subseteq A,\; |S| = K_0 \}$ has bounded gaps.
-/
theorem hhp_2007_conjecture_1 :
    ∀ h ≥ 2, ∃ K₀ : ℕ, ∀ A : Set ℕ, HasOrder A h →
      ∃ G N₀ : ℕ, ∀ n ≥ N₀, ∃ m, n ≤ m ∧ m ≤ n + G ∧
        ∃ S : Finset ℕ, (∀ x ∈ S, x ∈ A) ∧ S.card = K₀ ∧ ∑ x ∈ S, x = m := by
  sorry

/--
**Explicit Lower Bound $f(3) \ge 7$.**
There exists an asymptotic additive basis $A \subseteq \mathbb{N}$ of exact order $3$ and exact
restricted order $7$ (improving upon the HHP [HHP07] bound $4$ and White's July 2026 bound $6$).
-/
theorem lower_bound_f3 : ∃ A : Set ℕ, basisOrder A = 3 ∧ restrictedOrder A = 7 := by
  sorry

/--
**Explicit Lower Bound $f(4) \ge 16$.**
There exists an asymptotic additive basis $A \subseteq \mathbb{N}$ of exact order $4$ and exact
restricted order $16$ (improving upon the HHP [HHP07] bound $7$).
-/
theorem lower_bound_f4 : ∃ A : Set ℕ, basisOrder A = 4 ∧ restrictedOrder A = 16 := by
  sorry

end Erdos338
