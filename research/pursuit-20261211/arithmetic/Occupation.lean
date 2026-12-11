import Pointwise63Window

/-!
Uniform count for signed orbit positions with distinct k-step images.
The odd integer D may be any fixed positive denominator. Powers of
two in the moment below are ordinary natural-number weights.
-/

namespace Occupation
open Pointwise63Window

def separate (k : Nat) (x y : Int) := ¬ (2:Int)^k ∣ x-y

private theorem even_sep {D k : Nat} {x y : Int} (hx : x%2=0) (hy : y%2=0)
    (h : separate (k+1) x y) : separate k (step D x) (step D y) := by
  intro a
  apply h
  obtain ⟨m,hm⟩ := a
  refine ⟨m,?_⟩
  rw [Int.pow_succ,Int.mul_comm _ 2,Int.mul_assoc,← hm,Int.mul_sub,
      step_even hx,step_even hy]

private theorem odd_sep {D k : Nat} (hd : D%2=1) {x y : Int}
    (hx : x%2≠0) (hy : y%2≠0) (h : separate (k+1) x y) :
    separate k (step D x) (step D y) := by
  intro a
  apply h
  obtain ⟨m,hm⟩ := a
  have f : (2:Int)^(k+1) ∣ 3*(x-y) := by
    refine ⟨m,?_⟩
    rw [Int.pow_succ,Int.mul_comm _ 2,Int.mul_assoc,← hm,Int.mul_sub 2,
        step_odd hd hx,step_odd hd hy]
    omega
  have hj := Int.natAbs_dvd_natAbs.mpr f
  rw [Int.natAbs_pow,Int.natAbs_mul] at hj
  apply Int.natAbs_dvd_natAbs.mp
  rw [Int.natAbs_pow]
  exact ((by decide : Nat.Coprime (2:Int).natAbs (3:Int).natAbs).pow_left _).dvd_of_dvd_mul_left hj

def weight (D k : Nat) (l : List Int) :=
  (l.map (fun x => 2^(odds D x k) : Int → Nat)).sum

private theorem split_weight (D k : Nat) (l : List Int) :
    weight D (k+1) l =
      weight D k ((l.filter (fun x => x%2==0)).map (step D)) +
      2*weight D k ((l.filter (fun x => x%2!=0)).map (step D)) := by
  induction l with
  | nil => simp [weight]
  | cons x l ih =>
    by_cases h : x%2 = 0
    · simp [weight,odds,h] at ih ⊢
      omega
    · simp [weight,odds,h,Nat.pow_succ] at ih ⊢
      omega

theorem moment {D : Nat} (hd : D%2=1) (k : Nat) {l : List Int}
    (h : l.Pairwise (separate k)) : weight D k l ≤ 3^k := by
  induction k generalizing l with
  | zero =>
    cases l with
    | nil => simp [weight]
    | cons x l =>
      cases l with
      | nil => simp [weight,odds]
      | cons y l => exact False.elim ((List.pairwise_cons.mp h).1 y (by simp)
                         (by simp))
  | succ k ih =>
    have e : ((l.filter (fun x => x%2==0)).map (step D)).Pairwise (separate k) := by
      rw [List.pairwise_map]
      apply (h.filter _).imp_of_mem
      intro a b ha hb
      simp at ha hb
      exact even_sep ha.2 hb.2
    have o : ((l.filter (fun x => x%2!=0)).map (step D)).Pairwise (separate k) := by
      rw [List.pairwise_map]
      apply (h.filter _).imp_of_mem
      intro a b ha hb
      simp at ha hb
      exact odd_sep hd ha.2 hb.2
    rw [split_weight,Nat.pow_succ]
    have := ih e
    have := ih o
    omega

theorem carry_bound (D : Nat) (x : Int) (k : Nat) :
    odds D x k ≤ k ∧ carry D x k + 2^k ≤ 3^k := by
  induction k generalizing x with
  | zero => simp [odds,carry]
  | succ k ih =>
    obtain ⟨a,b⟩ := ih (step D x)
    have := Nat.pow_le_pow_right (by decide : 0 < 3) a
    rw [odds,carry,Nat.pow_succ,Nat.pow_succ]
    split <;> omega

private theorem small_image {D k q B : Nat} (hd : D%2 = 1)
    (bound : 3^q * (2*2^k) + D*3^k ≤ 2^k*B)
    {x : Int} (hx : x.natAbs < 2*2^k) (ho : odds D x k ≤ q) :
    (run D x k).natAbs ≤ B := by
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 2) (n := k))
  have h := Int.natAbs_add_le ((3:Int)^odds D x k * x) ((D:Int)*carry D x k)
  rw [← affine hd, Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_mul,Int.natAbs_pow,
      Int.natAbs_mul,Int.natAbs_natCast,Int.natAbs_natCast] at h
  refine Nat.le_trans h (Nat.le_trans (Nat.add_le_add ?_ ?_) bound)
  · exact Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) ho) (Nat.le_of_lt hx)
  · exact Nat.mul_le_mul_left _ (Nat.le_trans (Nat.le_add_right ..) (carry_bound D x k).2)

private theorem separate_all {x y : Int} {k : Nat}
    (hx : x.natAbs < 2*2^k) (hy : y.natAbs < 2*2^k) (hne : x ≠ y) :
    separate (k+2) x y := by
  intro h
  have hm := Nat.le_of_dvd (Int.natAbs_pos.mpr (show x-y ≠ 0 by omega))
    (Int.natAbs_dvd_natAbs.mpr h)
  rw [Int.natAbs_pow] at hm
  change 2^(k+2) ≤ (x-y).natAbs at hm
  rw [Nat.pow_succ,Nat.pow_succ] at hm
  have := Int.natAbs_sub_le x y
  omega

private theorem longer (D : Nat) (x : Int) (k : Nat) :
    odds D x k ≤ odds D x (k+2) := by
  induction k generalizing x with
  | zero => simp [odds]
  | succ k ih =>
    rw [Nat.succ_add]
    exact Nat.add_le_add (ih (step D x)) (Nat.le_refl (if x%2=0 then 0 else 1))

private theorem pay_bad (D k q : Nat) (l : List Int) :
    2^q * (l.filter (fun x => !(decide (odds D x k ≤ q)))).length ≤ weight D (k+2) l := by
  induction l with
  | nil => simp
  | cons x l ih =>
    by_cases h : odds D x k ≤ q
    · simp [weight,h] at ih ⊢
      exact Nat.le_trans ih (Nat.le_add_left ..)
    · have he : 2^q ≤ 2^(odds D x (k+2)) :=
        Nat.pow_le_pow_right (by decide) (Nat.le_trans (by omega) (longer D x k))
      simp [weight,h,Nat.mul_succ] at ih ⊢
      omega

private theorem count_interval {l : List Int} {B : Nat} (hn : l.Nodup)
    (h : ∀ x ∈ l, x.natAbs ≤ B) : l.length ≤ 2*B+1 := by
  let a := (List.range (2*B+1)).map (fun i : Nat => (i:Int)-B)
  have sub : l ⊆ a := by
    intro x hx
    have := h x hx
    refine List.mem_map.mpr ⟨(x+B).toNat,List.mem_range.mpr (by omega),by omega⟩
  simpa [a] using hn.length_le_of_subset sub

/-- The number of selected signed inputs in a symmetric dyadic window.
Distinctness is needed only at one common image time. -/
theorem count {D k q B : Nat} (hd : D%2 = 1)
    (bound : 3^q * (2*2^k) + D*3^k ≤ 2^k*B)
    {l : List Int} (window : ∀ x ∈ l, x.natAbs < 2*2^k)
    (images : (l.map (fun x => run D x k)).Nodup) :
    2^q*l.length ≤ 2^q*(2*B+1) + 3^(k+2) := by
  let f (x : Int) := decide (odds D x k ≤ q)
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map] at images
  have sep : l.Pairwise (separate (k+2)) := by
    apply images.imp_of_mem
    intro x y hx hy ne
    exact separate_all (window x hx) (window y hy) (fun h => ne (by rw [h]))
  have cost := Nat.le_trans (pay_bad D k q l) (moment hd _ sep)
  have lo : (l.filter f).length ≤ 2*B+1 := by
    have nod : ((l.filter f).map (fun x => run D x k)).Nodup :=
      List.pairwise_map.mpr (images.filter f)
    have hh := count_interval (B:=B) nod
    rw [List.length_map] at hh
    apply hh
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    obtain ⟨hx,hq⟩ := List.mem_filter.mp hx
    exact small_image hd bound (window x hx) (of_decide_eq_true hq)
  have he := (List.filter_append_perm f l).length_eq
  rw [List.length_append] at he
  rw [← he,Nat.mul_add]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ lo) cost

end Occupation

#print axioms Occupation.moment
#print axioms Occupation.count
