import Mathlib

/-!
# A120397: representing a prime as a sum of at most 3 primes, covering all smaller odd primes

Source: https://oeis.org/A120397
Credit: @philibosss

A120397 is the minimal number of steps needed to represent a prime `p ≥ 5` as a sum of at most 3
primes such that all the previous odd primes are represented. For example, the source gives
`13 = 2 + 11 = 3 + 5 + 5 = 3 + 3 + 7` (3 steps): together these representations use every odd
prime below 13 (3, 5, 7, 11).

The source states:

  "Conjecture: Every prime >=5 can be represented as a sum of at most 3 primes, such that all the
  previous odd primes are represented."

That is: for every prime `p ≥ 5` there is a finite family of representations of `p` as a sum of
at most 3 primes such that every odd prime `q < p` appears as a summand in at least one of them.

Formalization notes:
* A representation is a multiset `S` of at most 3 primes with sum `p`; a multiset allows repeated
  summands, as in the source's `3 + 5 + 5`. Order of summands does not matter.
* A family of representations ("steps") is a `Finset` of such multisets. The conjecture asserts
  only that such a family exists, not its minimal size (that is the sequence itself).
* "The previous odd primes" are the odd primes `q` with `q < p`.
* Relation to Goldbach: for odd primes `q < p`, `p - q` is even, so Goldbach's conjecture (every
  even number `≥ 4` is a sum of two primes) implies this statement. The converse is not known, so
  this is a weaker, separately open claim.
* Checked numerically before writing: no counterexample among primes `5 ≤ p ≤ 20000`.
-/

namespace OMA.S_oeis_a120397

/-- `S` is a representation of `p` as a sum of at most 3 primes. -/
def IsRep (p : ℕ) (S : Multiset ℕ) : Prop :=
  Multiset.card S ≤ 3 ∧ (∀ r ∈ S, r.Prime) ∧ S.sum = p

theorem main :
    ∀ p : ℕ, p.Prime → 5 ≤ p →
      ∃ R : Finset (Multiset ℕ), (∀ S ∈ R, IsRep p S) ∧
        ∀ q : ℕ, q.Prime → Odd q → q < p → ∃ S ∈ R, q ∈ S := by
  sorry

end OMA.S_oeis_a120397
