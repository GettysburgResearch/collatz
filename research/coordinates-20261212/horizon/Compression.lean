import Lattice
import Scale

/-!
From a sparse set of exceptional dates to an impossible sampled
recurrence. This file uses only positive integer sequences.
-/

namespace Horizon.Compression

def Slow (z : ℕ → ℕ) (j n : ℕ) : Prop :=
  ∀ t < n, 3 * z t ≤ 2 * z (t+1) ∧ 2 * z (t+1) ≤ 3 * z t + 3^(j+1)

theorem block {z : ℕ → ℕ} {j n : ℕ} (slow : Slow z j n)
    {u l : ℕ} (end_ : u+l ≤ n) :
    3^l * z u ≤ 2^l * z (u+l) ∧
    2^l * z (u+l) ≤ 3^l * z u + 3^l * 3^(j+1) := by
  suffices 3^l * z u ≤ 2^l * z (u+l) ∧
      2^l * (z (u+l) + 3^(j+1)) ≤ 3^l * (z u + 3^(j+1)) by
    rw [mul_add, mul_add] at this
    omega
  induction l with
  | zero => simp
  | succ l ih =>
    obtain ⟨lo,up⟩ := ih (by omega)
    obtain ⟨a,b⟩ := slow (u+l) (by omega)
    have b' : 2 * (z (u+l+1) + 3^(j+1)) ≤ 3 * (z (u+l) + 3^(j+1)) := by omega
    rw [← Nat.add_assoc, pow_succ 3, pow_succ 2]
    constructor
    · linarith [Nat.mul_le_mul_left (2^l) a]
    · linarith [Nat.mul_le_mul_left (2^l) b']

theorem clean {z : ℕ → ℕ} {u l : ℕ}
    (good : ∀ i < l, 2 * z (u+i+1) = 3 * z (u+i)) :
    2^l * z (u+l) = 3^l * z u := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [← Nat.add_assoc, pow_succ 2, mul_assoc, good l (by omega),
      ← mul_assoc, mul_comm (2^l), mul_assoc, ih (fun i hi => good i (by omega)),
      pow_succ' 3, mul_assoc]

def beginAt (h i : ℕ) := 64*h*i + 3*h

def finishAt (h i : ℕ) := 64*h*i + 62*h

def term (z : ℕ → ℕ) (h i : ℕ) := z (beginAt h i) / 2^(59*h)

theorem width {h a s i : ℕ} (ap : 0 < a) (room : 64*a*h ≤ s)
    (le : i ≤ 8*(128*a)) : finishAt h i ≤ 1025*s := by
  have hh := Nat.mul_le_mul_left (64*h) (show 1 ≤ a from ap)
  have t := Nat.mul_le_mul_left (64*h) le
  unfold finishAt
  nlinarith

theorem panel {z : ℕ → ℕ} {S : Finset ℕ} {s h a : ℕ} (ap : 0 < a)
    (room : 64*a*h ≤ s)
    (away : ∀ t ∈ S, ∀ i : ℕ, ¬ (64*h*i + 3*h ≤ t ∧ t < 64*h*i + 62*h))
    (ordinary : ∀ t < 1025*s, t ∉ S → 2*z (t+1) = 3*z t)
    {i : ℕ} (le : i ≤ 8*(128*a)) :
    z (beginAt h i) = 2^(59*h) * term z h i ∧
    z (finishAt h i) = 3^(59*h) * term z h i := by
  have w := width ap room le
  have end_ : beginAt h i + 59*h = finishAt h i := by
    unfold beginAt finishAt
    omega
  have equality : 2^(59*h) * z (finishAt h i) = 3^(59*h) * z (beginAt h i) := by
    rw [← end_]
    apply clean
    intro k hk
    apply ordinary _ (by omega)
    intro bad
    apply away _ bad i
    change beginAt h i ≤ _ ∧ _ < finishAt h i
    omega
  have div : 2^(59*h) ∣ z (beginAt h i) := by
    apply Nat.Coprime.dvd_of_dvd_mul_left
      ((show Nat.Coprime 2 3 by decide).pow (59*h) (59*h))
    exact ⟨_, equality.symm⟩
  have first : z (beginAt h i) = 2^(59*h) * term z h i :=
    (Nat.mul_div_cancel' div).symm
  refine ⟨first, ?_⟩
  apply Nat.eq_of_mul_eq_mul_left (show 0 < 2^(59*h) by positivity)
  rw [equality, first, mul_left_comm]

theorem strong {s j k : ℕ} (S : Finset ℕ) (z : ℕ → ℕ)
    (jp : 10 ≤ k) (size : s = 2^(20*k))
    (inRange : ∀ t ∈ S, t ≤ Lattice.C*s) (few : S.card ≤ k)
    (cost : j+2 ≤ 2^(7*k+40))
    (zp : 0 < z 0) (small : z 0 ≤ 2^(2*s))
    (slow : Slow z j (1025*s))
    (ordinary : ∀ t < 1025*s, t ∉ S → 2*z (t+1) = 3*z t) : False := by
  obtain ⟨a,h,ap,hj,ha,room,tail,away⟩ := Lattice.avoid S jp size inRange few
  have series := fun {i : ℕ} (le : i ≤ 8*(128*a)) =>
    panel (z := z) ap room away ordinary le
  have ep : 3*h ≤ 1025*s := by
    have := width ap room (i := 0) (by omega)
    unfold finishAt at this
    omega
  have init := series (i := 0) (by omega)
  have e0 : beginAt h 0 = 3*h := by simp [beginAt]
  rw [e0] at init
  have first := block slow (u := 0) (l := 3*h) (by omega)
  rw [zero_add] at first
  have hp : 0 < h := by omega
  apply Scale.impossible (h := h) (d := 128*a) (y := term z h) hp
    (by omega) (ha.trans Nat.lt_two_pow_self.le)
  · by_contra! bad
    have zero : term z h 0 = 0 := by omega
    have w := first.1
    rw [init.1, zero, mul_zero, mul_zero] at w
    exact Nat.not_lt.mpr w (by positivity)
  · have zle : term z h 0 ≤ z (3*h) := by
      rw [init.1]
      exact Nat.le_mul_of_pos_left _ (by positivity)
    have z2 : z (3*h) ≤ 3^(3*h)*z 0 + 3^(3*h)*3^(j+1) :=
      le_trans (Nat.le_mul_of_pos_left _ (by positivity)) first.2
    have b1 : 3^(3*h) ≤ (2 : ℕ)^(6*h) := by
      rw [show 6*h = 2*(3*h) by omega, pow_mul 2]
      exact Nat.pow_le_pow_left (by decide) _
    have b2 : 3^(j+1) ≤ (2 : ℕ)^(2*h) := by
      rw [pow_mul]
      exact (Nat.pow_le_pow_right (by decide) (show j+1 ≤ h by omega)).trans
        (Nat.pow_le_pow_left (by decide) _)
    have hh : 2*h ≤ 2*s := by
      have v := Nat.mul_le_mul_right h (show 1 ≤ 64*a by omega)
      omega
    have b3 := b2.trans (Nat.pow_le_pow_right (by decide) hh)
    apply le_trans (zle.trans z2)
    apply le_trans (Nat.add_le_add (Nat.mul_le_mul b1 small) (Nat.mul_le_mul b1 b3))
    rw [← pow_add, ← Nat.mul_two, ← pow_succ]
    apply Nat.pow_le_pow_right (by decide)
    have u := Nat.mul_le_mul_left (64*a) (show 2*(h+1) ≤ 3*h by omega)
    have v := Nat.mul_le_mul_right h (show 1 ≤ a from ap)
    nlinarith
  · intro i hi
    have left := series hi.le
    have right := series (i := i+1) hi
    have align : finishAt h i + 5*h = beginAt h (i+1) := by
      unfold finishAt beginAt
      ring
    have end_ : finishAt h i + 5*h ≤ 1025*s := by
      rw [align]
      apply le_trans _ (width ap room (show i+1 ≤ 8*(128*a) from hi))
      unfold beginAt finishAt
      omega
    have compressed := block slow end_
    rw [align, right.1, left.2, ← mul_assoc, ← mul_assoc (2^(5*h)),
        ← pow_add, ← pow_add, show 5*h+59*h = 64*h by omega] at compressed
    have cost : 3^(5*h) * 3^(j+1) ≤ (2 : ℕ)^(10*h) := by
      rw [← pow_add]
      apply le_trans (Nat.pow_le_pow_right (by decide) (show 5*h+(j+1) ≤ 6*h by omega))
      rw [pow_mul, pow_mul]
      exact Nat.pow_le_pow_left (by decide) _
    exact ⟨compressed.1, compressed.2.trans (Nat.add_le_add_left cost _)⟩

theorem contradiction {s j : ℕ} (S : Finset ℕ) (z : ℕ → ℕ)
    (jp : 10 ≤ j) (size : s = 2^(20*j))
    (inRange : ∀ t ∈ S, t ≤ Lattice.C*s) (few : S.card ≤ j)
    (zp : 0 < z 0) (small : z 0 ≤ 2^(2*s))
    (slow : Slow z j (1025*s))
    (ordinary : ∀ t < 1025*s, t ∉ S → 2*z (t+1) = 3*z t) : False := by
  apply strong S z jp size inRange few _ zp small slow ordinary
  have bound := Nat.lt_two_pow_self (n := 7*j+40)
  omega

end Horizon.Compression
