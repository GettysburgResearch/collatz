import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Rat
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-!
Bits supplied to a rational affine recurrence need not be the parities
of its states. On a loop they are nevertheless uniquely determined.
A second theorem carries out elimination of one summand on the dates
where a rational linear equation has been supplied.
-/
namespace ForcedWords
open Finset

def clean (x : ℚ) : Prop := ∃ b a : ℤ, b % 2 = 1 ∧ (b:ℚ)*x = a

def rule (x y : ℚ) (e : ℕ) : Prop :=
  e ≤ 1 ∧ 2*y=3^e*x+e

lemma prev {x y : ℚ} {e : ℕ} (h : rule x y e) (hy : clean y) : clean x := by
  obtain ⟨b,a,hb,ha⟩ := hy
  obtain ⟨he,ht⟩ := h
  have h' : (b:ℚ)*(3^e*x+e) = 2*a := by rw [← ht, ← ha]; ring
  rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
  · refine ⟨b,2*a,hb,?_⟩
    simpa using h'
  · refine ⟨3*b,2*a-b,?_,?_⟩
    · omega
    · push_cast
      simp only [pow_one, Nat.cast_one] at h'
      rw [← h']
      ring

lemma oddpow (q : ℕ) : (3:ℤ)^q % 2 = 1 := by
  induction q with
  | zero => decide
  | succ q ih =>
    rw [pow_succ, Int.mul_emod, ih]
    decide

lemma expand (X : ℕ → ℚ) (e : ℕ → ℕ) (m : ℕ)
    (h : ∀ t < m, rule (X t) (X (t+1)) (e t)) :
    ∃ q : ℕ, ∃ c : ℤ, 2^m * X m = 3^q * X 0 + c := by
  induction m with
  | zero => exact ⟨0, 0, by simp⟩
  | succ m ih =>
    obtain ⟨q,c,hc⟩ := ih fun t ht => h t (by omega)
    refine ⟨e m+q,3^(e m)*c + 2^m*(e m:ℤ), ?_⟩
    have ht := (h m (by omega)).2
    push_cast
    rw [pow_succ, mul_assoc, ht, pow_add]
    calc
      _ = 3^(e m) * (2^m * X m) + 2^m * (e m:ℚ) := by ring
      _ = _ := by rw [hc]; ring

theorem clean_loop (X : ℕ → ℚ) (e : ℕ → ℕ) (m : ℕ) (hm : 0<m)
    (h : ∀ t < m, rule (X t) (X (t+1)) (e t)) (hc : X m = X 0) :
    ∀ t ≤ m, clean (X t) := by
  obtain ⟨q,c,hq⟩ := expand X e m h
  have hend : clean (X m) := by
    refine ⟨2^m-3^q,c,?_,?_⟩
    · cases m with
      | zero => omega
      | succ n =>
        have := oddpow q
        rw [pow_succ]
        omega
    · push_cast
      rw [sub_mul, hq, hc, add_sub_cancel_left]
  intro t ht
  exact Nat.decreasingInduction' (motive := fun j => clean (X j))
    (fun j hj _ ha => prev (h j hj) ha) ht hend

lemma incompatible {u v : ℚ} (hu : clean u) (hv : clean v) :
    2*v ≠ 3*(2*u)+1 := by
  obtain ⟨b,a,hb,ha⟩ := hu
  obtain ⟨d,c,hd,hc⟩ := hv
  intro h
  have hi : 2*b*c = 6*d*a + b*d := by
    apply (Int.cast_inj (α := ℚ)).mp
    push_cast
    rw [← ha, ← hc]
    calc
      _ = (b:ℚ)*d*(2*v) := by ring
      _ = _ := by rw [h]; ring
  have hh : b*d%2=1 := by rw [Int.mul_emod, hb, hd]; decide
  rw [show 2*b*c=2*(b*c) by ring,show 6*d*a=6*(d*a) by ring] at hi
  omega

lemma unique {x u v : ℚ} {a b : ℕ}
    (hu : clean u) (hv : clean v) (ha : rule x u a) (hb : rule x v b) :
    a=b ∧ u=v := by
  obtain ⟨ha,ea⟩ := ha
  obtain ⟨hb,eb⟩ := hb
  rcases (show a=b ∨ (a=0 ∧ b=1) ∨ (a=1 ∧ b=0) by omega) with he|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · subst b
    exact ⟨rfl,mul_left_cancel₀ (by decide : (2:ℚ)≠0) (ea.trans eb.symm)⟩
  · simp only [pow_zero,one_mul,Nat.cast_zero,add_zero,pow_one,Nat.cast_one] at ea eb
    exact (incompatible hu hv (by rw [ea,eb])).elim
  · simp only [pow_zero,one_mul,Nat.cast_zero,add_zero,pow_one,Nat.cast_one] at ea eb
    exact (incompatible hv hu (by rw [eb,ea])).elim

theorem period (X : ℕ → ℚ) (e : ℕ → ℕ) (m p : ℕ) (hm : 0<m)
    (h : ∀ t < m, rule (X t) (X (t+1)) (e t))
    (hc : X m = X 0) (hp : X p = X 0) :
    ∀ i, p+i<m → e i = e (p+i) := by
  have hc' := clean_loop X e m hm h hc
  have step (i : ℕ) (hi : p+i<m) (hs : X i = X (p+i)) :
      e i = e (p+i) ∧ X (i+1) = X (p+i+1) := by
    have h1 := h i (by omega)
    rw [hs] at h1
    exact unique (hc' _ (by omega)) (hc' _ (by omega)) h1 (h _ hi)
  have state (i : ℕ) (hi : p+i ≤ m) : X i = X (p+i) := by
    induction i with
    | zero => simpa using hp.symm
    | succ i ih => exact (step i (by omega) (ih (by omega))).2
  exact fun i hi => (step i hi (state i hi.le)).1

variable {ι : Type*} [DecidableEq ι]

/-- Eliminate coordinate i on a whole class of dates.
The relation has already been divided by the common normalizing
factor. H is the corresponding homogeneous multiplier. -/
theorem eliminate (X H : ℕ → ℚ) (e : ℕ → ℕ) (m : ℕ)
    (h : ∀ t < m, rule (X t) (X (t+1)) (e t))
    (hH : ∀ t < m, 2*H (t+1) = 3^(e t)*H t)
    (S : Finset ℕ) (I : Finset ι) (a c : ι → ℚ) (u : ℕ → ι → ℚ)
    (b : ℚ) (i : ι) (hi : i ∈ I) (ha : a i ≠ 0)
    (hx : ∀ t ∈ S, X t = ∑ j ∈ I, c j * u t j)
    (he : ∀ t ∈ S, ∑ j ∈ I, a j * (c j * u t j) = b * H t) :
    ∃ (Y : ℕ → ℚ) (d : ι → ℚ),
      (∀ t < m, rule (Y t) (Y (t+1)) (e t)) ∧
      (∀ t ∈ S, Y t = ∑ j ∈ I.erase i, d j * u t j) := by
  refine ⟨fun t => X t - b / a i * H t, fun j => (1 - a j / a i) * c j, ?_, ?_⟩
  · intro t ht
    refine ⟨(h t ht).1, ?_⟩
    rw [mul_sub, (h t ht).2, mul_left_comm (2:ℚ) (b / a i), hH t ht]
    ring
  · intro t ht
    dsimp only
    rw [sum_erase_eq_sub hi, div_self ha, sub_self, zero_mul, zero_mul, sub_zero,
        hx t ht, show b / a i * H t = b * H t / a i by ring, ← he t ht,
        div_eq_mul_inv, Finset.sum_mul, ← Finset.sum_sub_distrib]
    exact sum_congr rfl (fun j _ => by ring)

end ForcedWords

#print axioms ForcedWords.clean_loop
#print axioms ForcedWords.period
#print axioms ForcedWords.eliminate
