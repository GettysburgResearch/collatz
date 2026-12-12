import Window
import Mathlib.Data.Nat.Choose.Sum

/-!
The real arithmetic behind the all-moment estimate. At a first downward
crossing every suffix of the shortcut path has multiplier at most one.
For each number q of odd departures the normalized mass of any finite
family of these paths to a fixed terminal is at most 8*q*(q+1)+4.
Only the nonnegative-integer, finite-depth statement is formalized.
-/

namespace Kepler.Marked
open Finset

def Safe (x t : ℕ) := ∀ i, i ≤ t → 3^(odds (walk x i) (t-i)) ≤ 2^(t-i)

theorem safe_first {x t : ℕ}
    (h : ∀ i, i < t → walk x t < walk x i) : Safe x t := by
  intro i hi
  rcases hi.eq_or_lt with rfl | e
  · simp [odds]
  apply Nat.le_of_mul_le_mul_right _ (Nat.zero_lt_of_lt (h i e))
  have a := lower (walk x i) (t-i)
  rw [← walk_add, Nat.add_sub_of_le hi] at a
  exact a.trans (Nat.mul_le_mul_left _ (h i e).le)

/-- Testing just odd departures suffices, as for a reversed valuation word. -/
theorem safe_of_odd {x t : ℕ}
    (h : ∀ i, i < t → walk x i % 2 = 1 →
      3^(odds (walk x i) (t-i)) ≤ 2^(t-i)) : Safe x t := by
  induction t generalizing x with
  | zero =>
    intro i hi
    simp [odds]
  | succ t ih =>
    have z : Safe (step x) t := by
      apply ih
      intro i hi hi1
      have g := h (1+i) (by omega)
      rw [walk_add, Nat.add_comm 1 i, Nat.succ_sub_succ] at g
      exact g hi1
    intro j hj
    cases j with
    | succ i =>
      rw [Nat.succ_sub_succ, Nat.add_comm i 1, walk_add]
      exact z i (by omega)
    | zero =>
      by_cases e : x % 2 = 1
      · exact h 0 (by omega) e
      have a : odds x (t+1) = odds (step x) t := by
        rw [Nat.add_comm t 1, odds_add]
        simp only [odds,walk,show x%2=0 by omega, Nat.zero_add]
      have u := z 0 (Nat.zero_le _)
      simp only [walk,Nat.sub_zero] at u ⊢
      rw [a]
      exact u.trans (Nat.pow_le_pow_right (by decide) (by omega))

theorem Safe.full {x t : ℕ} (h : Safe x t) : 3^(odds x t) ≤ 2^t := by
  simpa only [walk, Nat.sub_zero] using h 0 (Nat.zero_le _)

theorem Safe.tail {x t : ℕ} (h : Safe x (t+1)) : Safe (step x) t := by
  intro i hi
  have a := h (1+i) (by omega)
  rw [walk_add, Nat.add_comm 1 i, Nat.succ_sub_succ] at a
  exact a

/-- Sharp additive distortion along a path with all suffix gains at most one. -/
theorem Safe.band {x t : ℕ} (h : Safe x t) :
    3*(2^t*walk x t) ≤ 3*(3^(odds x t)*x) + odds x t*2^t := by
  induction t generalizing x with
  | zero => simp [odds,walk]
  | succ t ih =>
    have a := ih h.tail
    have b := h.full
    have c : odds x (t+1) = x%2 + odds (step x) t := by
      rw [Nat.add_comm t 1, odds_add]
      simp only [walk,odds,Nat.zero_add]
    have d : walk x (t+1) = walk (step x) t := by
      rw [Nat.add_comm t 1, walk_add]
      rfl
    rw [d,c,Nat.pow_add 3,Nat.pow_succ 2]
    rw [c,Nat.pow_add,Nat.pow_succ] at b
    by_cases e : x%2 = 0
    · have u : 2*step x = x := by simp [step,e]; omega
      rw [e, Nat.pow_zero, Nat.one_mul, Nat.zero_add]
      have v := congrArg (fun z => 3^(odds (step x) t)*z) u
      grind
    · have u : 2*step x = 3*x+1 := by simp [step,e]; omega
      have v := congrArg (fun z => 3^(odds (step x) t)*z) u
      have r : x%2 = 1 := by omega
      rw [r, Nat.pow_one] at b ⊢
      grind

def Fiber (J : Finset ℕ) (t q y : ℕ) :=
  ∀ x ∈ J, Safe x t ∧ odds x t = q ∧ walk x t = y

/-- Diameter estimate with denominator 2^t cleared. -/
theorem Fiber.bound {J : Finset ℕ} {t q y : ℕ} (f : Fiber J t q y) :
    3^q * J.card ≤ (q+1)*2^t := by
  rcases J.eq_empty_or_nonempty with rfl | h
  · simp
  obtain ⟨a,ha,la⟩ := exists_min_image J id h
  obtain ⟨b,hb,ub⟩ := exists_max_image J id h
  simp only [id_eq] at la ub
  have r : J.card ≤ b-a+1 := by
    suffices c : J.card ≤ (range (b-a+1)).card by simpa using c
    apply card_le_card_of_injOn (fun z => z-a)
    · intro z hz
      have l := la z hz
      have u := ub z hz
      exact mem_range.mpr (show z-a < b-a+1 by omega)
    · intro i hi j hj e
      have i1 := la i hi
      have j1 := la j hj
      change i-a = j-a at e
      omega
  have a1 := (f a ha).1.band
  have a2 := (f a ha).1.full
  have b1 := lower b t
  rw [(f a ha).2.1, (f a ha).2.2] at a1
  rw [(f a ha).2.1] at a2
  rw [(f b hb).2.1, (f b hb).2.2] at b1
  have p := Nat.mul_le_mul_left (3^q) (show J.card+a ≤ b+1 by
    have u := la b hb
    omega)
  rw [Nat.mul_add,Nat.mul_add,Nat.mul_one] at p
  rw [Nat.add_one_mul]
  omega

theorem Fiber.choose {J : Finset ℕ} {t q y : ℕ} (f : Fiber J t q y) :
    J.card ≤ Nat.choose t q := by
  have b : J.card ≤ ((range t).powersetCard q).card := by
    apply card_le_card_of_injOn (fun x => mask x t)
    · intro x hx
      apply mem_powersetCard.mpr
      exact ⟨filter_subset _ _, (mask_size x t).trans (f x hx).2.1⟩
    · intro x hx z hz e
      exact mask_decode e ((f x hx).2.2.trans (f z hz).2.2.symm)
  simpa only [card_powersetCard,card_range] using b

theorem Fiber.tail {J : Finset ℕ} {t q y : ℕ} (f : Fiber J t q y)
    (ht : 8*q ≤ t) :
    4^(t-8*q) * (3^q * J.card) ≤ 2^t * 3^(t-8*q) := by
  have e : 6^q * 3^(8*q) ≤ 4^(8*q) := by
    rw [Nat.pow_mul,Nat.pow_mul,← Nat.mul_pow]
    exact Nat.pow_le_pow_left (by decide) _
  have b : 2^(t-q)*J.card ≤ 3^t := by
    have c := f.choose
    have h : q ∈ range (t+1) := mem_range.mpr (by omega)
    let u : ℕ → ℕ := fun j => 1^j * 2^(t-j)*Nat.choose t j
    have d : u q ≤ ∑ j ∈ range (t+1), u j := single_le_sum (f:=u)
      (fun _ _ => Nat.zero_le _) h
    have s : ∑ j ∈ range (t+1), u j = 3^t := by
      simpa only [u, Nat.cast_id] using (add_pow (1:ℕ) 2 t).symm
    rw [s] at d
    dsimp [u] at d
    rw [one_pow,Nat.one_mul] at d
    exact (Nat.mul_le_mul_left _ c).trans d
  have h : q ≤ t := by omega
  have z : 4^t * (3^q*J.card) ≤ 2^t * 6^q * 3^t := by
    have a := Nat.mul_le_mul_left (2^t*6^q) b
    have s : 4^t = 2^t*2^t := by rw [← Nat.mul_pow]
    have u : 6^q = 2^q*3^q := by rw [← Nat.mul_pow]
    have v : 2^q*2^(t-q)=2^t := by rw [← Nat.pow_add, Nat.add_sub_of_le h]
    rw [s]
    rw [u] at a ⊢
    calc
      _ = 2^t*(2^q*3^q)*(2^(t-q)*J.card) := by
        calc
          _ = 2^t * (2^q*2^(t-q)) * (3^q*J.card) := by rw [v]
          _ = _ := by ac_rfl
      _ ≤ _ := a
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (a:=4) (n:=8*q) (by decide))
  rw [← Nat.mul_assoc,← Nat.pow_add,Nat.add_sub_of_le ht]
  refine z.trans ?_
  have v : 3^t = 3^(8*q)*3^(t-8*q) := by rw [← Nat.pow_add, Nat.add_sub_of_le ht]
  calc
    _ = 2^t*(6^q*3^(8*q))*3^(t-8*q) := by rw [v]; ac_rfl
    _ ≤ 2^t*4^(8*q)*3^(t-8*q) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ e)
    _ = _ := by ac_rfl


theorem geom_cap {g : ℕ → ℕ} {h M : ℕ}
    (hg : ∀ j, j < h → 4^j * g j ≤ M*3^j) :
    ∑ j ∈ range h, g j ≤ 4*M := by
  suffices e : 4^h*(∑ j ∈ range h, g j) + 4*M*3^h ≤ 4^h*(4*M) by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide) : 0 < 4^h)
    omega
  induction h with
  | zero => simp
  | succ n ih =>
    have a := ih (fun i hi => hg i (by omega))
    have b := hg n (Nat.lt_succ_self n)
    rw [sum_range_succ,Nat.pow_succ,Nat.pow_succ]
    grind

/-- Uniform polynomial bound for any finite selection of surviving
paths, summed over their total clocks up to a common cutoff. -/
theorem killed_bound {h q y : ℕ} (J : ℕ → Finset ℕ)
    (f : ∀ t ≤ h, Fiber (J t) t q y) :
    ∑ t ∈ range (h+1), 2^(h-t)*(3^q*(J t).card) ≤
        (8*q*(q+1)+4)*2^h := by
  let u (t : ℕ) := 2^(h-t)*(3^q*(J t).card)
  let k := min (8*q) (h+1)
  have sub : k ≤ h+1 := Nat.min_le_right _ _
  have short : ∑ t ∈ range k, u t ≤ k*((q+1)*2^h) := by
    have a : ∀ t ∈ range k, u t ≤ (q+1)*2^h := by
      intro t ht
      have b : t ≤ h := by have := mem_range.mp ht; omega
      calc
        _ ≤ 2^(h-t)*((q+1)*2^t) := Nat.mul_le_mul_left _ (f t b).bound
        _ = (q+1)*(2^(h-t)*2^t) := by ac_rfl
        _ = _ := by rw [← Nat.pow_add,Nat.sub_add_cancel b]
    have d : ∑ _ ∈ range k, (q+1)*2^h = k*((q+1)*2^h) := by
      rw [sum_const_nat (m:=(q+1)*2^h) (fun _ _ => rfl),card_range]
    exact (sum_le_sum a).trans d.le
  have long : ∑ j ∈ range (h+1-k), u (k+j) ≤ 4*2^h := by
    apply geom_cap
    intro j hj
    have a : k+j ≤ h := by omega
    have b : k = 8*q := by unfold k at *; omega
    have c := (f (k+j) a).tail (by omega)
    rw [show k+j-8*q=j by omega] at c
    change 4^j*(2^(h-(k+j))*(3^q*(J (k+j)).card)) ≤ 2^h*3^j
    calc
      _ = 2^(h-(k+j))*(4^j*(3^q*(J (k+j)).card)) := by ac_rfl
      _ ≤ 2^(h-(k+j))*(2^(k+j)*3^j) := Nat.mul_le_mul_left _ c
      _ = _ := by rw [← Nat.mul_assoc,← Nat.pow_add,Nat.sub_add_cancel a]
  have a := sum_range_add u k (h+1-k)
  rw [Nat.add_sub_of_le sub] at a
  change ∑ t ∈ range (h+1), u t ≤ _
  rw [a, Nat.add_mul, Nat.mul_assoc (8*q) (q+1)]
  exact Nat.add_le_add (short.trans (Nat.mul_le_mul_right _ (Nat.min_le_left _ _))) long

theorem first_landing_bound {h q y : ℕ} (J : ℕ → Finset ℕ)
    (f : ∀ t ≤ h, ∀ x ∈ J t, odds x t = q ∧ walk x t = y ∧
      ∀ j, j < t → y < walk x j) :
    ∑ t ∈ range (h+1), 2^(h-t)*(3^q*(J t).card) ≤
        (8*q*(q+1)+4)*2^h := by
  apply killed_bound (y:=y)
  intro t ht x hx
  obtain ⟨a,b,c⟩ := f t ht x hx
  refine ⟨safe_first ?_,a,b⟩
  rwa [b]

end Kepler.Marked

#print axioms Kepler.Marked.safe_of_odd
#print axioms Kepler.Marked.first_landing_bound

#print axioms Kepler.Marked.safe_first
#print axioms Kepler.Marked.Safe.band
#print axioms Kepler.Marked.Fiber.bound
#print axioms Kepler.Marked.Fiber.tail
#print axioms Kepler.Marked.killed_bound
