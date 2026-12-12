import Occupation

/-!
Counting representatives with distinct pairs (image, number of odd steps),
in a translated interval. The signed map, affine identity and parity moment
come from Pointwise63Window and Occupation. The cross-section argument uses
arbitrary labels, so neither real logarithms nor infinite trajectories need
to be encoded here.
-/

namespace Symbolic63.Crossings
open Pointwise63Window Occupation

def mark (D k : Nat) (x : Int) : Int × Nat := (run D x k, odds D x k)

theorem local_carry (D k : Nat) (x : Int) :
    carry D x k ≤ 2^k * 3^(odds D x k) := by
  induction k generalizing x with
  | zero => simp [carry]
  | succ k ih =>
    have h := ih (step D x)
    have hu : 3^(odds D (step D x) k) ≤ 2^k * 3^(odds D (step D x) k) := by
      have := Nat.mul_le_mul_right (3^(odds D (step D x) k))
        (show 1 ≤ 2^k from Nat.pow_pos (by decide))
      rwa [Nat.one_mul] at this
    rw [carry,odds,Nat.pow_succ]
    split
    · rw [Nat.add_zero,Nat.add_zero,show 2^k*2*3^(odds D (step D x) k) =
        2*(2^k * 3^(odds D (step D x) k)) by ac_rfl]
      omega
    · rw [Nat.pow_succ, show 2^k*2*(3^(odds D (step D x) k)*3) =
        6*(2^k * 3^(odds D (step D x) k)) by
          rw [show (6:Nat) = 2*3 by decide]; ac_rfl]
      omega

/-- Subtract the known translation at each possible odd count. -/
def aligned (D k : Nat) (b x : Int) :=
  run D x k - (3:Int)^(odds D x k)*(b/2^k)

theorem aligned_bound {D k : Nat} {b x : Int} (hd : D%2=1)
    (hx : b ≤ x ∧ x < b+2^k) :
    0 ≤ aligned D k b x ∧ aligned D k b x < ((D+2)*3^(odds D x k) : Nat) := by
  let B := (2:Int)^k
  let Q := (3:Int)^(odds D x k)
  have hp : 0 < B := Int.pow_pos (by decide)
  have hq : 0 < Q := Int.pow_pos (by decide)
  have hb : 0 ≤ x-B*(b/B) ∧ x-B*(b/B) < 2*B := by
    have h1 := Int.emod_nonneg b (show B ≠ 0 by omega)
    have h2 := Int.emod_lt_of_pos b hp
    have h3 := Int.emod_add_mul_ediv b B
    change b ≤ x ∧ x < b+B at hx
    omega
  have hc : (carry D x k : Int) ≤ B*Q := by
    have h := Int.ofNat_le.mpr (local_carry D k x)
    rw [Int.natCast_mul,Int.natCast_pow,Int.natCast_pow] at h
    exact h
  have he : B * aligned D k b x =
      Q*(x-B*(b/B)) + (D:Int)*carry D x k := by
    unfold aligned B Q
    rw [Int.mul_sub,affine hd,Int.mul_sub]
    rw [show (2:Int)^k * (3^(odds D x k)*(b/2^k)) =
      3^(odds D x k)*(2^k*(b/2^k)) by ac_rfl]
    omega
  constructor
  · apply Int.le_of_mul_le_mul_left _ hp
    rw [he,Int.mul_zero]
    exact Int.add_nonneg (Int.mul_nonneg (by omega) hb.1)
      (Int.mul_nonneg (by omega) (by omega))
  · apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hp)
    rw [he,Int.natCast_mul,Int.natCast_pow,Int.natCast_add]
    change _ < B*((D+2)*Q)
    have h1 := Int.mul_lt_mul_of_pos_left hb.2 hq
    have h2 := Int.mul_le_mul_of_nonneg_left hc (Int.natCast_nonneg D)
    rw [show B*((D+2)*Q) = Q*(2*B)+(D:Int)*(B*Q) by
      rw [Int.add_mul,Int.mul_add]; ac_rfl]
    exact Int.add_lt_add_of_lt_of_le h1 h2

def slot (D k : Nat) (b x : Int) : Nat :=
  (D+2)*3^(odds D x k) + (aligned D k b x).toNat

private theorem slot_lower {D k : Nat} {b x y : Int} (hd : D%2=1)
    (hx : b ≤ x ∧ x < b+2^k) (h : odds D x k < odds D y k) :
    slot D k b x < slot D k b y := by
  obtain ⟨hn,hb⟩ := aligned_bound hd hx
  have hu := (Int.toNat_lt hn).mpr hb
  have hh := Nat.mul_le_mul_left (D+2)
    (Nat.pow_le_pow_right (n:=3) (by decide) (show odds D x k+1 ≤ odds D y k from h))
  rw [Nat.pow_succ,← Nat.mul_assoc] at hh
  unfold slot
  omega

theorem slot_mark {D k : Nat} {b x y : Int} (hd : D%2=1)
    (hx : b ≤ x ∧ x < b+2^k) (hy : b ≤ y ∧ y < b+2^k)
    (hs : slot D k b x = slot D k b y) : mark D k x = mark D k y := by
  have ho : odds D x k = odds D y k := by
    rcases Nat.lt_trichotomy (odds D x k) (odds D y k) with h|h|h
    · have := slot_lower hd hx h; omega
    · exact h
    · have := slot_lower hd hy h; omega
  have h1 := (aligned_bound hd hx).1
  have h2 := (aligned_bound hd hy).1
  unfold slot at hs
  rw [ho] at hs
  have he : aligned D k b x = aligned D k b y := by omega
  unfold aligned at he
  rw [ho] at he
  unfold mark
  rw [ho,show run D x k = run D y k by omega]

private theorem pay_bad (D k q : Nat) (l : List Int) :
    2^q * (l.filter (fun x => !(decide (odds D x k ≤ q)))).length ≤ weight D k l := by
  induction l with
  | nil => simp
  | cons x l ih =>
    by_cases h : odds D x k ≤ q
    · simp [weight,h] at ih ⊢
      exact Nat.le_trans ih (Nat.le_add_left ..)
    · have he : 2^q ≤ 2^(odds D x k) := Nat.pow_le_pow_right (by decide) (by omega)
      simp [weight,h,Nat.mul_succ] at ih ⊢
      omega

private theorem separate_window {k : Nat} {b x y : Int}
    (hx : b ≤ x ∧ x < b+2^k) (hy : b ≤ y ∧ y < b+2^k) (hne : x ≠ y) :
    separate k x y := by
  intro h
  have hh := Nat.le_of_dvd (Int.natAbs_pos.mpr (show x-y ≠ 0 by omega))
    (Int.natAbs_dvd_natAbs.mpr h)
  have ht : ((2:Int)^k).natAbs = 2^k := by rw [Int.natAbs_pow]; rfl
  rw [ht] at hh
  have hv : ((2^k:Nat):Int) = 2^k := by rw [Int.natCast_pow]; rfl
  omega

/-- Any selected list whose k-step pair is distinct. -/
theorem count {D k : Nat} {b : Int} {l : List Int} (hd : D%2=1)
    (window : ∀ x ∈ l, b ≤ x ∧ x < b+2^k)
    (tags : (l.map (mark D k)).Nodup) (q : Nat) :
    2^q*l.length ≤ 2^q*(2*((D+2)*3^q)) + 3^k := by
  let f (x : Int) := decide (odds D x k ≤ q)
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map] at tags
  have sep : l.Pairwise (separate k) := by
    apply tags.imp_of_mem
    intro x y hx hy hn
    exact separate_window (window x hx) (window y hy) (fun h => hn (by rw [h]))
  have cost := Nat.le_trans (pay_bad D k q l) (moment hd _ sep)
  have lo : (l.filter f).length ≤ 2*((D+2)*3^q) := by
    have nod : ((l.filter f).map (slot D k b)).Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply (tags.filter f).imp_of_mem
      intro x y hx hy hn he
      exact hn (slot_mark hd (window _ (List.mem_filter.mp hx).1)
        (window _ (List.mem_filter.mp hy).1) he)
    have sub : (l.filter f).map (slot D k b) ⊆ List.range (2*((D+2)*3^q)) := by
      intro y hy
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
      obtain ⟨hx,hq⟩ := List.mem_filter.mp hx
      have hr : odds D x k ≤ q := of_decide_eq_true hq
      obtain ⟨hn,hb⟩ := aligned_bound hd (window x hx)
      have hu := (Int.toNat_lt hn).mpr hb
      have ht := Nat.mul_le_mul_left (D+2) (Nat.pow_le_pow_right (n:=3) (by decide) hr)
      apply List.mem_range.mpr
      unfold slot
      omega
    simpa using nod.length_le_of_subset sub
  have he := (List.filter_append_perm f l).length_eq
  rw [List.length_append] at he
  rw [← he,Nat.mul_add]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ lo) cost

/-- A label H may take values in any type. It suffices that equal marked
endpoints force equal labels. We choose at most one integer per label. -/
theorem representatives {α : Type} {D k : Nat} {b : Int} {l : List Int}
    (hd : D%2=1) (window : ∀ x ∈ l, b ≤ x ∧ x < b+2^k)
    (H : Int → α)
    (forced : ∀ x ∈ l, ∀ y ∈ l, mark D k x = mark D k y → H x = H y)
    (different : (l.map H).Nodup) (q : Nat) :
    2^q*l.length ≤ 2^q*(2*((D+2)*3^q)) + 3^k := by
  apply count hd window _ q
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map] at different ⊢
  apply different.imp_of_mem
  intro x y hx hy hn he
  exact hn (forced x hx y hy he)

/-- On a level crossed by the normalized interval [x/H,(x+1/3)/H),
the function h ↦ floor(u*h) recovers x from its height h. We only use
this recovery property and the equality rule for H. -/
theorem selected {α : Type} {D t : Nat} {b : Int} {l : List Int}
    (hd : D%2=1) (window : ∀ x ∈ l, b ≤ x ∧ x < b+2^(13*t))
    (H : Int → α) (pick : α → Int)
    (forced : ∀ x ∈ l, ∀ y ∈ l, mark D (13*t) x = mark D (13*t) y → H x = H y)
    (recovers : ∀ x ∈ l, pick (H x) = x) (different : l.Nodup) :
    l.length ≤ (2*D+5)*6561^t := by
  have nod : (l.map H).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    rw [List.nodup_iff_pairwise_ne] at different
    apply different.imp_of_mem
    intro x y hx hy hn he
    exact hn (by rw [← recovers x hx,← recovers y hy,he])
  have h := representatives hd window H forced nod (8*t)
  have he : 3^(13*t) ≤ 2^(8*t) * 3^(8*t) := by
    rw [Nat.pow_mul,Nat.pow_mul 2,Nat.pow_mul 3,← Nat.mul_pow]
    exact Nat.pow_le_pow_left (by decide) _
  have hu : l.length ≤ 2*((D+2)*3^(8*t)) + 3^(8*t) := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 2) (n:=8*t))
    rw [Nat.mul_add]
    omega
  rw [Nat.pow_mul,show (3:Nat)^8=6561 by decide,Nat.add_mul] at hu
  rw [Nat.add_mul,Nat.mul_assoc]
  omega

#print axioms count
#print axioms representatives
#print axioms selected

end Symbolic63.Crossings
