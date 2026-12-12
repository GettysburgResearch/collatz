import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite parts of ManyTracks.md. The triangular mask test, including its
Dirichlet pigeonhole step, works in any dimension. The final readout
lemma detects the minimum grade without knowing the odd states.
-/
namespace ManyTracks
open Finset

theorem margins :
    (2:ℕ)^19 < 3^12 ∧ (2:ℕ)^65 < 5^28 ∧
    (3049 * 12 - 1000 * 19) * 19 * 28 < 65 * 1000 * 12^2 ∧
    3049 * 12 < 2 * 19 * 1000 ∧
    332 * 3005 < 1000^2 ∧
    1000 * 40 < 331 * (40+81) ∧
    951 * (41 * 1000 + 2 * 13 * 40) < 1000 * 40 * 1000 ∧
    77 * 13 > 1000 ∧ 77 * 81 < 6300 := by decide +kernel

/-- Divide a nontrivial small relation by its common powers of two. -/
theorem primitive {r T : ℕ} (d : Fin r → ℤ) (B : ℕ)
    (v : Fin r → ℤ) (hv : ∀ i, |v i| ≤ (B:ℤ))
    (ht : |∑ i, v i * d i| ≤ (T:ℤ)) (hn : ∃ i, v i ≠ 0) :
    ∃ w : Fin r → ℤ, (∀ i, |w i| ≤ (B:ℤ)) ∧
      |∑ i, w i * d i| ≤ (T:ℤ) ∧ ∃ i, ¬(2:ℤ) ∣ w i := by
  induction B generalizing v with
  | zero =>
    obtain ⟨i, hi⟩ := hn
    have := abs_le.mp (hv i)
    omega
  | succ B ih =>
    by_cases h : ∃ i, ¬(2:ℤ) ∣ v i
    · exact ⟨v, hv, ht, h⟩
    have he : ∀ i, (2:ℤ) ∣ v i := fun i => by
      by_contra hi
      exact h ⟨i,hi⟩
    let u (i : Fin r) := v i / 2
    have hu (i : Fin r) : u i * 2 = v i := Int.ediv_mul_cancel (he i)
    have huB (i : Fin r) : |u i| ≤ (B:ℤ) := by
      have := abs_le.mp (hv i)
      have := hu i
      apply abs_le.mpr
      omega
    have hut : |∑ i, u i * d i| ≤ (T:ℤ) := by
      have hx : (∑ i, u i * d i) * 2 = ∑ i, v i * d i := by
        rw [sum_mul]
        exact sum_congr rfl fun i _ => by rw [mul_right_comm, hu]
      have := abs_le.mp ht
      apply abs_le.mpr
      omega
    have hun : ∃ i, u i ≠ 0 := by
      obtain ⟨i, hi⟩ := hn
      exact ⟨i, fun hi0 => hi (by rw [← hu, hi0, zero_mul])⟩
    obtain ⟨w, hw, hwt, hwo⟩ := ih u huB hut hun
    exact ⟨w, fun i => le_trans (hw i) (by omega), hwt, hwo⟩

/-- A bounded nonzero integer linear combination, with some odd coefficient. -/
theorem small_odd {r H T B K : ℕ} (d : Fin r → ℤ)
    (hd : ∀ i, |d i| ≤ (H:ℤ)) (ht : 0 < T)
    (hcover : 2*r*B*H < K*T) (hsize : K < B^r) :
    ∃ w : Fin r → ℤ, (∀ i, |w i| ≤ (B:ℤ)) ∧
      |∑ i, w i * d i| ≤ (T:ℤ) ∧ ∃ i, ¬(2:ℤ) ∣ w i := by
  let c : ℤ := (r:ℤ) * B * H
  let S (v : Fin r → Fin B) := ∑ i, ((v i).val : ℤ) * d i
  have bound (v : Fin r → Fin B) : |S v| ≤ c := by
    calc
      _ ≤ ∑ i, |((v i).val : ℤ) * d i| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ _i : Fin r, (B:ℤ) * H := by
        apply sum_le_sum
        intro i _
        rw [Int.abs_eq_natAbs, Int.natAbs_mul, Int.natAbs_natCast, Nat.cast_mul, Int.natCast_natAbs]
        exact mul_le_mul (by exact_mod_cast (v i).isLt.le) (hd i)
          (abs_nonneg _) (Int.natCast_nonneg _)
      _ = c := by simp [c, mul_assoc]
  have hT : (0:ℤ) < T := by omega
  let q (v : Fin r → Fin B) := (S v + c) / (T:ℤ)
  have hq (v : Fin r → Fin B) : 0 ≤ q v ∧ q v < (K:ℤ) := by
    have h := abs_le.mp (bound v)
    constructor
    · exact Int.ediv_nonneg (by omega) (by omega)
    · apply (Int.ediv_lt_iff_lt_mul hT).mpr
      have hx : 2*c < (K:ℤ)*T := by
        unfold c
        rw [← mul_assoc, ← mul_assoc]
        exact_mod_cast hcover
      omega
  let bin (v : Fin r → Fin B) : Fin K := ⟨(q v).toNat, by have := hq v; omega⟩
  have hcard : Fintype.card (Fin K) < Fintype.card (Fin r → Fin B) := by
    simpa only [Fintype.card_fun, Fintype.card_fin] using hsize
  obtain ⟨v, u, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt bin hcard
  have he : q v = q u := by
    have h : (q v).toNat = (q u).toNat := congrArg Fin.val heq
    have := hq v
    have := hq u
    omega
  have near (z : Fin r → Fin B) :
      q z * T ≤ S z + c ∧ S z + c < q z * T + T := by
    exact ⟨Int.ediv_mul_le _ hT.ne', by
      simpa only [q, add_mul, one_mul] using Int.lt_ediv_add_one_mul_self (S z + c) hT⟩
  let w (i : Fin r) : ℤ := (v i).val - (u i).val
  apply primitive d B w
  · intro i
    unfold w
    apply abs_le.mpr
    omega
  · have hsum : (∑ i, w i * d i) = S v - S u := by
      simp only [w, sub_mul, sum_sub_distrib, S]
    rw [hsum]
    apply abs_le.mpr
    have h1 := near v
    rw [he] at h1
    have h2 := near u
    omega
  · by_contra h
    apply hne
    funext i
    have hw : w i = 0 := by
      by_contra hi
      exact h ⟨i,hi⟩
    unfold w at hw
    omega

/-- The rows are the invisible-mask candidates and the columns the chosen pairs.
A nonzero diagonal modulo two and zero entries to its right are incompatible
with invisibility to every admissible small relation. -/
theorem triangular_test {r H T B K : ℕ} (d : Fin r → ℤ)
    (m : Fin r → Fin r → ℤ)
    (hd : ∀ i, |d i| ≤ (H:ℤ)) (ht : 0 < T)
    (hcover : 2*r*B*H < K*T) (hsize : K < B^r)
    (hdiag : ∀ i, ¬(2:ℤ) ∣ m i i)
    (htri : ∀ i j, i < j → (2:ℤ) ∣ m i j) :
    ∃ w : Fin r → ℤ, (∀ i, |w i| ≤ (B:ℤ)) ∧
      |∑ i, w i * d i| ≤ (T:ℤ) ∧ ∃ t, ¬(2:ℤ) ∣ ∑ i, w i * m t i := by
  obtain ⟨w, hw, hwt, hodd⟩ := small_odd d hd ht hcover hsize
  let A := univ.filter (fun i => ¬(2:ℤ) ∣ w i)
  have ha : A.Nonempty := by
    obtain ⟨i, hi⟩ := hodd
    exact ⟨i, mem_filter.mpr ⟨mem_univ _, hi⟩⟩
  let t := A.min' ha
  have htw : ¬(2:ℤ) ∣ w t := (mem_filter.mp (min'_mem A ha)).2
  refine ⟨w, hw, hwt, t, ?_⟩
  have hrest : (2:ℤ) ∣ ∑ i ∈ univ.erase t, w i * m t i := by
    apply dvd_sum
    intro i hi
    rcases lt_or_gt_of_ne (mem_erase.mp hi).1 with h | h
    · have hwi : (2:ℤ) ∣ w i := by
        by_contra hno
        exact h.not_ge (min'_le A i (mem_filter.mpr ⟨mem_univ _, hno⟩))
      exact dvd_mul_of_dvd_left hwi _
    · exact dvd_mul_of_dvd_right (htri t i h) _
  have hmain : ¬(2:ℤ) ∣ w t * m t t := by
    rw [Int.two_dvd_ne_zero, Int.mul_emod, Int.two_dvd_ne_zero.mp htw,
      Int.two_dvd_ne_zero.mp (hdiag t)]
    decide
  rw [← sum_erase_add _ _ (mem_univ t)]
  exact fun h => hmain ((dvd_add_right hrest).mp h)

/-- A separating family on many coordinates contains a triangular sequence. -/
theorem separating_masks {α : Type*} [Fintype α] (good : (α → Bool) → Prop)
    (sep : ∀ a b, a ≠ b → ∃ u, good u ∧ u a ≠ u b)
    (r : ℕ) (hsize : 2^(r-1) < Fintype.card α) :
    ∃ (a b : ℕ → α) (u : ℕ → α → Bool), ∀ i, i < r →
      good (u i) ∧ u i (a i) ≠ u i (b i) ∧ ∀ j, j < i → u j (a i) = u j (b i) := by
  induction r with
  | zero =>
    obtain ⟨x⟩ := Fintype.card_pos_iff.mp (lt_of_le_of_lt (Nat.zero_le _) hsize)
    exact ⟨fun _ => x, fun _ => x, fun _ _ => false, by intros; omega⟩
  | succ n ih =>
    rw [Nat.succ_sub_one] at hsize
    have hpow : 2^(n-1) ≤ (2:ℕ)^n := Nat.pow_le_pow_right (by decide) (by omega)
    obtain ⟨a,b,u,hu⟩ := ih (lt_of_le_of_lt hpow hsize)
    let code (x : α) (k : Fin n) := u k.val x
    have hc : Fintype.card (Fin n → Bool) < Fintype.card α := by
      simpa only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] using hsize
    obtain ⟨x,y,hne,hxy⟩ := Fintype.exists_ne_map_eq_of_card_lt code hc
    obtain ⟨v,hv,hvxy⟩ := sep x y hne
    refine ⟨fun i => if i = n then x else a i,
      fun i => if i = n then y else b i, fun i => if i = n then v else u i, ?_⟩
    intro i hi
    by_cases h : i = n
    · subst i
      simp only [ite_true]
      exact ⟨hv,hvxy,fun j hj => by
        rw [ite_eq_right (show j ≠ n by omega)]
        exact congrFun hxy ⟨j,hj⟩⟩
    · simp only [ite_eq_right h]
      obtain ⟨hg,hne',ht⟩ := hu i (by omega)
      exact ⟨hg,hne',fun j hj => by rw [ite_eq_right (show j ≠ n by omega)]; exact ht j hj⟩

def bit {α : Type*} (u : α → Bool) (a : α) : ℤ := if u a then 1 else 0

/-- Applied to one representative per class, this bounds the number of classes.
Only projections built from r bounded pair differences are needed. -/
theorem class_count {α : Type*} [Fintype α] {r H T B K : ℕ} (z : α → ℤ)
    (hd : ∀ a b, |z a - z b| ≤ (H:ℤ)) (ht : 0 < T)
    (hcover : 2*r*B*H < K*T) (hsize : K < B^r)
    (invisible : (α → Bool) → Prop)
    (sep : ∀ a b, a ≠ b → ∃ u, invisible u ∧ u a ≠ u b)
    (hidden : ∀ u, invisible u → ∀ (a b : Fin r → α) (w : Fin r → ℤ),
      (∀ i, |w i| ≤ (B:ℤ)) → |∑ i, w i * (z (a i) - z (b i))| ≤ (T:ℤ) →
      (2:ℤ) ∣ ∑ i, w i * (bit u (a i) - bit u (b i))) :
    Fintype.card α ≤ 2^(r-1) := by
  by_contra! h
  obtain ⟨a,b,u,hu⟩ := separating_masks invisible sep r h
  let d (i : Fin r) := z (a i.val) - z (b i.val)
  let m (i j : Fin r) := bit (u i.val) (a j.val) - bit (u i.val) (b j.val)
  have hdiag (i : Fin r) : ¬(2:ℤ) ∣ m i i := by
    have hi := (hu i.val i.isLt).2.1
    unfold m bit
    cases hx : u i.val (a i.val) <;> cases hy : u i.val (b i.val) <;>
      simp [hx,hy] at hi ⊢
  have htri (i j : Fin r) (hij : i < j) : (2:ℤ) ∣ m i j := by
    unfold m bit
    rw [(hu j.val j.isLt).2.2 i.val hij, sub_self]
    exact dvd_zero _
  obtain ⟨w,hw,hwz,t,htm⟩ := triangular_test d m (fun i => hd _ _) ht
    hcover hsize hdiag htri
  exact htm (hidden _ (hu t.val t.isLt).1 (fun i => a i.val)
    (fun i => b i.val) w hw hwz)

/-- Reading the exact dyadic valuation of a measurement by its minimum mask. -/
theorem read_minimum {r a : ℕ} (x w : Fin r → ℤ) (g : Fin r → ℕ)
    (hodd : ∀ i, ¬(2:ℤ) ∣ x i) (hg : ∀ i, a ≤ g i)
    (hmask : ¬(2:ℤ) ∣ ∑ i, w i * (if g i = a then 1 else 0)) :
    ∃ z : ℤ, ¬(2:ℤ) ∣ z ∧
      (∑ i, w i * ((2:ℤ)^g i * x i)) = (2:ℤ)^a * z := by
  let f (i : Fin r) := (2:ℤ)^(g i - a) * x i
  refine ⟨∑ i, w i * f i, ?_, ?_⟩
  · have hdiff : (2:ℤ) ∣ (∑ i, w i * f i) -
        (∑ i, w i * (if g i = a then 1 else 0)) := by
      rw [← sum_sub_distrib]
      apply dvd_sum
      intro i _
      rw [← mul_sub]
      apply dvd_mul_of_dvd_right
      by_cases h : g i = a
      · simp only [f, h, Nat.sub_self, pow_zero, one_mul, ite_true]
        have := hodd i
        omega
      · rw [ite_eq_right h, sub_zero]
        exact dvd_mul_of_dvd_left (dvd_pow_self _ (by have := hg i; omega)) _
    intro h
    exact hmask (by omega)
  · rw [mul_sum]
    apply sum_congr rfl
    intro i _
    have hx : (2:ℤ)^g i = 2^a * 2^(g i - a) := by
      rw [← pow_add, Nat.add_sub_of_le (hg i)]
    unfold f
    rw [hx]
    ring

private theorem drop_three {n : ℕ} (x : ℤ) (hd : (2:ℤ)^n ∣ 3*x) :
    (2:ℤ)^n ∣ x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    have hd2 : (2:ℤ) ∣ 3*x := dvd_trans (dvd_pow_self _ (by omega)) hd
    obtain ⟨y, rfl⟩ : (2:ℤ) ∣ x := by omega
    rw [pow_succ, mul_left_comm (3:ℤ), mul_comm (2:ℤ), mul_dvd_mul_iff_right
      (show (2:ℤ) ≠ 0 by decide)] at hd
    rw [pow_succ, mul_comm (2:ℤ) y]
    exact mul_dvd_mul_right (ih y hd) _

/-- A homogeneous difference is fixed by its initial size and the calendar. -/
theorem homogeneous_zero (b : ℕ → ℕ) (x : ℕ → ℤ) (n : ℕ)
    (step : ∀ i, i < n → (2:ℤ)^b i * x (i+1) = 3*x i)
    (small : |x 0| < (2:ℤ)^(∑ i ∈ range n, b i)) : x 0 = 0 := by
  have h : ∀ k, k ≤ n → ∀ m : ℕ, (2:ℤ)^m ∣ x k →
      (2:ℤ)^((∑ i ∈ range k, b i) + m) ∣ x 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk m hm
      rw [sum_range_succ, add_assoc]
      apply ih (by omega)
      apply drop_three
      rw [← step k hk, pow_add]
      exact mul_dvd_mul_left _ hm
  have hd := h n le_rfl 0 (by simp)
  rw [add_zero] at hd
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
  rw [Int.abs_eq_natAbs] at small
  have hp : 0 ≤ (2:ℤ)^(∑ i ∈ range n, b i) := pow_nonneg (by decide) _
  have hcast := Int.natAbs_of_nonneg hp
  omega

/-- Two-window version of the readout. Here p and z are differences between
the two candidates for the measured states and the anchor, respectively.
The initial short homogeneous segment fixes p. The readout hypotheses
advance its equality and the longer homogeneous relation for z. -/
theorem recover_anchor {ι : Type*} (b : ℕ → ℕ) (p : ℕ → ι → ℤ) (z : ℕ → ℤ)
    (k n : ℕ)
    (init : ∀ t, t < k → ∀ j, (2:ℤ)^b t * p (t+1) j = 3*p t j)
    (small : ∀ j, |p 0 j| < (2:ℤ)^(∑ i ∈ range k, b i))
    (readout : ∀ t, t < n → (∀ j, p t j = 0) →
      (∀ j, p (t+1) j = 0) ∧ (2:ℤ)^b t * z (t+1) = 3*z t)
    (bound : |z 0| < (2:ℤ)^(∑ i ∈ range n, b i)) : z 0 = 0 := by
  have h : ∀ t, t ≤ n → ∀ j, p t j = 0 := by
    intro t
    induction t with
    | zero =>
      exact fun _ j => homogeneous_zero b (fun i => p i j) k
        (fun i hi => init i hi j) (small j)
    | succ t ih =>
      intro ht
      exact (readout t ht (ih (by omega))).1
  exact homogeneous_zero b z n (fun i hi => (readout i hi (h i hi.le)).2) bound

#print axioms recover_anchor
#print axioms margins
#print axioms triangular_test
#print axioms class_count
#print axioms read_minimum
end ManyTracks
