import Std

/-!
The integer parts of BANDS.md. A count path is cut just before its first
jump below the chosen binary precision. The resulting column is then
used in the divisibility test. The last theorem rules out short relations
on columns with separated orders at three.

This file does not assume or prove a Subspace Theorem. The probabilistic
choice of paths and cutoff and the height estimate are outside Lean.
-/

namespace Collatz.Bands

theorem powerDvd {a : Int} {i j : Nat} (h : i ≤ j) : a^i ∣ a^j := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le h
  exact ⟨a^k, by rw [hk, Int.pow_add]⟩

/-- Before a low jump the original and cut frequencies agree to H bits. -/
theorem cut {H k : Nat} (Z d : Nat → Int) (b R r : Nat → Nat)
    (hR : R 0 = 0)
    (hs : ∀ j < k, R (j+1) = R j + r j)
    (hp : ∀ j < k, 3^r j * Z (j+1) = Z j + 2^b j * d j)
    (hc : ∀ j < k, d j = 0 ∨ H ≤ b j) :
    (2:Int)^H ∣ 3^R k * Z k - Z 0 := by
  induction k with
  | zero =>
    simp [hR]
  | succ k ih =>
    have old := ih (fun i hi => hs i (by omega)) (fun i hi => hp i (by omega))
      (fun i hi => hc i (by omega))
    have dj : (2:Int)^H ∣ 2^b k * d k := by
      rcases hc k (by omega) with h | h
      · simp [h]
      · exact Int.dvd_mul_of_dvd_left (powerDvd h)
    have fact : (3:Int)^R (k+1) * Z (k+1) - Z 0 =
        (3^R k * Z k - Z 0) + 3^R k * (2^b k * d k) := by
      rw [hs k (by omega), Int.pow_add, Int.mul_assoc, hp k (by omega), Int.mul_add]
      omega
    rw [fact]
    exact Int.dvd_add old (Int.dvd_mul_of_dvd_right dj)

/-- A congruence of the input frequencies remains one after all cuts. -/
theorem totalCut {H : Nat} {α : Type} (A B w : α → Int) (xs : List α)
    (h : ∀ i ∈ xs, (2:Int)^H ∣ B i - A i)
    (hi : (2:Int)^H ∣ (xs.map (fun i => w i * A i)).sum) :
    (2:Int)^H ∣ (xs.map (fun i => w i * B i)).sum := by
  suffices hd : (2:Int)^H ∣ (xs.map (fun i => w i * B i)).sum -
      (xs.map (fun i => w i * A i)).sum by
    have h' := Int.dvd_add hd hi
    simpa using h'
  clear hi
  induction xs with
  | nil => simp
  | cons x xs ih =>
    specialize ih (fun i h' => h i (by simp [h']))
    rw [List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
    have hx : (2:Int)^H ∣ w x * B x - w x * A x := by
      rw [← Int.mul_sub]
      exact Int.dvd_mul_of_dvd_right (h x (by simp))
    rw [show w x * B x + (xs.map (fun i => w i * B i)).sum -
        (w x * A x + (xs.map (fun i => w i * A i)).sum) =
        (w x * B x - w x * A x) +
        ((xs.map (fun i => w i * B i)).sum - (xs.map (fun i => w i * A i)).sum)
        by omega]
    exact Int.dvd_add hx ih

private theorem threeOfUnit {a b : Int} (hu : ¬ (3:Int) ∣ b)
    (hab : (3:Int) ∣ a*b) : (3:Int) ∣ a := by
  have hm : a*b % 3 = 0 := Int.emod_eq_zero_of_dvd hab
  rw [Int.mul_emod] at hm
  have hb : b%3 = 1 ∨ b%3 = 2 := by omega
  rcases hb with hb | hb <;> rw [hb] at hm <;> omega

private theorem powerOfUnit {a b : Int} {k : Nat} (hu : ¬ (3:Int) ∣ b)
    (hab : (3:Int)^k ∣ a*b) : (3:Int)^k ∣ a := by
  induction k generalizing a with
  | zero => simp
  | succ k ih =>
    have h3 : (3:Int) ∣ a*b :=
      Int.dvd_trans (by rw [Int.pow_succ]; exact Int.dvd_mul_left _ _) hab
    obtain ⟨u, rfl⟩ := threeOfUnit hu h3
    rw [Int.pow_succ, Int.mul_comm ((3:Int)^k), Int.mul_assoc] at hab
    rw [Int.pow_succ, Int.mul_comm ((3:Int)^k)]
    have h' := ih (Int.dvd_of_mul_dvd_mul_left (by decide : (3:Int) ≠ 0) hab)
    exact Int.mul_dvd_mul_left _ h'

/-- A column 3^exp * unit and its candidate relation coefficient. -/
structure Column where
  exp : Nat
  unit : Int
  coeff : Int

def Column.term (x : Column) : Int := 3^x.exp * (x.coeff * x.unit)

private theorem tailDvd {k : Nat} {xs : List Column}
    (h : ∀ x ∈ xs, k ≤ x.exp) : (3:Int)^k ∣ (xs.map Column.term).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_left (powerDvd (h x (by simp))))
      (ih (fun y hy => h y (by simp [hy])))

/-- Strict gaps at three rule out every nonzero relation of height
below the specified bound, even when some coefficients vanish. -/
theorem noShortRelation {gap : Nat} (xs : List Column)
    (order : xs.Pairwise (fun x y => x.exp + gap ≤ y.exp))
    (units : ∀ x ∈ xs, ¬ (3:Int) ∣ x.unit)
    (small : ∀ x ∈ xs, x.coeff.natAbs < 3^gap)
    (sumZero : (xs.map Column.term).sum = 0) :
    ∀ x ∈ xs, x.coeff = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.pairwise_cons] at order
    rw [List.map_cons, List.sum_cons] at sumZero
    have ht := tailDvd order.1
    have hd : (3:Int)^x.exp * 3^gap ∣ 3^x.exp * (x.coeff * x.unit) := by
      rw [← Int.pow_add]
      change (3:Int)^(x.exp+gap) ∣ x.term
      rw [show x.term = -(xs.map Column.term).sum by omega]
      exact Int.dvd_neg.mpr ht
    have hp : (3:Int)^gap ∣ x.coeff := powerOfUnit (units x (by simp))
      (Int.dvd_of_mul_dvd_mul_left (Int.pow_ne_zero (by decide : (3:Int) ≠ 0)) hd)
    have hx : x.coeff = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hp
      (by simpa [Int.natAbs_pow] using small x (by simp))
    have ht0 : (xs.map Column.term).sum = 0 := by
      simpa [Column.term, hx] using sumZero
    have hxs := ih order.2 (fun y hy => units y (by simp [hy]))
      (fun y hy => small y (by simp [hy])) ht0
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact hxs y hy

end Collatz.Bands
