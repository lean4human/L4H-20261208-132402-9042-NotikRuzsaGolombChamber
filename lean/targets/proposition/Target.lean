import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.GroupTheory.OrderOfElement

open scoped BigOperators

/-- The labelled distances are indexed by increasing pairs of mark indices. -/
def NotikRuzsaLabel (n : ℕ) : Type := {p : Fin (n + 1) × Fin (n + 1) // p.1 < p.2}

private instance (n : ℕ) : Fintype (NotikRuzsaLabel n) :=
  inferInstanceAs (Fintype {p : Fin (n + 1) × Fin (n + 1) // p.1 < p.2})

private instance (n : ℕ) : DecidableEq (NotikRuzsaLabel n) :=
  inferInstanceAs (DecidableEq {p : Fin (n + 1) × Fin (n + 1) // p.1 < p.2})

/-- The sum of kept gaps starting at mark `i` and ending at mark `j`. -/
def notikRuzsaIntervalSum {A : Type} [AddCommMonoid A] {n : ℕ} (g : Fin n → A) (i j : ℕ) : A :=
  ∑ k : Fin n, if i ≤ k.val ∧ k.val < j then g k else 0

/-- The labelled distance from the first mark of the pair to the second. -/
def notikRuzsaDistance {A : Type} [AddCommMonoid A] {n : ℕ} (g : Fin n → A) (p : NotikRuzsaLabel n) : A :=
  notikRuzsaIntervalSum g p.val.1.val p.val.2.val

/-- The reference distances are distinct. The candidate has unit separation from zero
and between distances in the reference order. -/
def NotikRuzsaChamberOrder {A : Type} [AddCommMonoid A] [One A] [LE A] {n : ℕ}
    (reference : Fin n → ℕ) (g : Fin n → A) : Prop :=
  (∀ p q : NotikRuzsaLabel n, notikRuzsaDistance reference p = notikRuzsaDistance reference q → p = q) ∧
    (∀ p : NotikRuzsaLabel n, 1 ≤ notikRuzsaDistance g p) ∧
    ∀ p q : NotikRuzsaLabel n, notikRuzsaDistance reference p < notikRuzsaDistance reference q →
      notikRuzsaDistance g p + 1 ≤ notikRuzsaDistance g q

/-- The reference distances are distinct, and the reference is the only shortest point
of its real chamber. The first mark is fixed at zero in gap coordinates. -/
def NotikRuzsaUniqueShortest {n : ℕ} (g : Fin n → ℕ) : Prop :=
  NotikRuzsaChamberOrder g (fun i => (g i : ℝ)) ∧
    ∀ x : Fin n → ℝ, NotikRuzsaChamberOrder g x →
      notikRuzsaIntervalSum x 0 n ≤ ((notikRuzsaIntervalSum g 0 n : ℕ) : ℝ) → x = fun i => (g i : ℝ)

/-- The cut starts at a member of the cyclic set. The omitted gap has size
`N - notikRuzsaIntervalSum g 0 n` and is at least as large as every kept gap. -/
def NotikRuzsaLargestGapCut {N n : ℕ} (residues : Fin N → Prop) (start : Fin N)
    (g : Fin n → ℕ) : Prop :=
  (∀ i : Fin n, 0 < g i) ∧ notikRuzsaIntervalSum g 0 n < N ∧
    (∀ i : Fin n, g i ≤ N - notikRuzsaIntervalSum g 0 n) ∧
    ∀ r : Fin N, residues r ↔
      ∃ i : Fin (n + 1), r.val = (start.val + notikRuzsaIntervalSum g 0 i.val) % N

/-- After multiplication by `u`, a Ruzsa residue comes from a CRT solution
with residue `i` modulo `p - 1` and residue `generator ^ i` modulo `p`. -/
def NotikRuzsaResidue {p : ℕ} (generator : ZMod p) (u : ℕ) (r : Fin (p * (p - 1))) : Prop :=
  ∃ s : Fin (p * (p - 1)), ∃ i : Fin (p - 1),
    r.val = (u * s.val) % (p * (p - 1)) ∧ s.val % (p - 1) = i.val ∧
      (s.val : ZMod p) = generator ^ i.val

/-- The Ruzsa assertion over every prime modulus and choice of primitive root. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ), p.Prime →
    ∀ (generator : ZMod p) (u : ℕ), orderOf generator = p - 1 →
      u.Coprime (p * (p - 1)) →
      ∀ (start : Fin (p * (p - 1))) (g : Fin (p - 2) → ℕ),
        NotikRuzsaLargestGapCut (NotikRuzsaResidue generator u) start g → NotikRuzsaUniqueShortest g
