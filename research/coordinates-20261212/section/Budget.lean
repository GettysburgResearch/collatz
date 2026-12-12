import Section
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.List.Nodup
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
An all-time estimate. Termination at the specified output and
survival with few erasures use the same cover of input residues.
-/
namespace Erasure

def erased : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => erased k (F x) + if x%4=2 then 1 else 0

def Event (m d y x : Nat) : Prop :=
  ∃ n, erased n x ≤ d ∧ (steps F n x = y ∨ m ≤ n)

noncomputable section

open Classical in
def preimage (m a r : Nat) : Nat :=
  if h : ∃ z, (3*z+a) % (2^m) = r then h.choose else 0

theorem invert_mod (m a x : Nat) :
    preimage m a ((3*x+a) % 2^m) ≡ x [MOD 2^m] := by
  have h : ∃ z, (3*z+a) % 2^m = (3*x+a) % 2^m := ⟨x,rfl⟩
  unfold preimage
  rw [dite_eq_left h]
  have cop : Nat.Coprime (2^m) 3 := Nat.Coprime.pow_left m (by decide)
  apply Nat.ModEq.cancel_left_of_coprime cop
  exact Nat.ModEq.add_right_cancel' a h.choose_spec

def fromA (m r : Nat) := (4*preimage m 0 r) % 2^(m+2)
def fromB (m r : Nat) := (2*preimage m 2 r + 1) % 2^(m+1)
def fromC (m r : Nat) := (4*r+2) % 2^(m+2)

theorem invA (m x : Nat) : fromA m (3*x % 2^m) = (4*x) % 2^(m+2) := by
  have h := (invert_mod m 0 x).mul_left' 4
  rw [show 4*2^m=2^(m+2) by rw [Nat.pow_add,Nat.mul_comm]] at h
  exact h

theorem invB (m x : Nat) : fromB m ((3*x+2) % 2^m) = (2*x+1) % 2^(m+1) := by
  have h := ((invert_mod m 2 x).mul_left' 2).add_right 1
  rw [show 2*2^m=2^(m+1) by rw [Nat.pow_succ,Nat.mul_comm]] at h
  exact h

theorem invC (m x : Nat) : fromC m (x % 2^m) = E x % 2^(m+2) := by
  have hp : (x % 2^m) ≡ x [MOD 2^m] := Nat.mod_mod _ _
  have h := (hp.mul_left' 4).add_right 2
  rw [show 4*2^m=2^(m+2) by rw [Nat.pow_add,Nat.mul_comm]] at h
  exact h

def cover (y : Nat) : Nat → Nat → List Nat
  | 0, _ => [0]
  | 1, _ => [0,1]
  | m+2, d =>
    (y % 2^(m+2)) :: ((cover y m d).map (fromA m) ++
      (cover y (m+1) d).map (fromB (m+1)) ++
      if d=0 then [] else (cover y m (d-1)).map (fromC m))

theorem captured (y m d x : Nat) (e : Event m d y x) : x % 2^m ∈ cover y m d := by
  induction m using Nat.strongRecOn generalizing d x with
  | ind m ih =>
    match m with
    | 0 => simp [cover]; omega
    | 1 => simp [cover]; omega
    | m+2 =>
      rw [cover,List.mem_cons,List.mem_append,List.mem_append]
      obtain ⟨_ | n,b,h⟩ := e
      · left
        rw [steps] at h
        have : x = y := by omega
        rw [this]
      right
      rw [erased] at b
      rw [steps] at h
      by_cases hb : x%2=1
      · left; right
        obtain ⟨k,rfl⟩ : ∃ k, x = 2*k+1 := ⟨x/2,by omega⟩
        rw [(branches k).2.1] at h b
        have u : Event (m+1) d y (3*k+2) := ⟨n,by omega,by omega⟩
        rw [← invB (m+1)]
        exact List.mem_map.mpr ⟨_,ih _ (by omega) _ _ u,rfl⟩
      by_cases ha : x%4=0
      · left; left
        obtain ⟨k,rfl⟩ : ∃ k, x = 4*k := ⟨x/4,by omega⟩
        rw [(branches k).1] at h b
        have u : Event m d y (3*k) := ⟨n,by omega,by omega⟩
        rw [← invA]
        exact List.mem_map.mpr ⟨_,ih _ (by omega) _ _ u,rfl⟩
      right
      obtain ⟨k,rfl⟩ : ∃ k, x = E k := ⟨x/4,by unfold E; omega⟩
      have hc : E k % 4=2 := by unfold E; omega
      rw [(branches k).2.2] at h b
      rw [ite_eq_left hc] at b
      have u : Event m (d-1) y k := ⟨n,by omega,by omega⟩
      rw [ite_eq_right (show d ≠ 0 by omega), ← invC]
      exact List.mem_map.mpr ⟨_,ih _ (by omega) _ _ u,rfl⟩

/-- A two-parameter bound. One can use r=7/4 and t=4,
or r arbitrarily close to two with t close to one. -/
theorem cover_size {r t : ℝ} (hr : 3/2 ≤ r) (ht : 1 ≤ t)
    (hs : t * (r+1) + 1 ≤ t * r^2)
    (y m d : Nat) : ((cover y m d).length : ℝ) + 1 ≤ 2 * t^d * r^m := by
  have ht' : 0 < t := by linarith
  have hr' : 0 < r := by linarith
  have ht1 : 1 ≤ t^d := one_le_pow₀ ht
  induction m using Nat.strongRecOn generalizing d with
  | ind m ih =>
    match m with
    | 0 => simp [cover]; linarith
    | 1 =>
      have w := mul_le_mul_of_nonneg_right ht1 hr'.le
      simp [cover]
      linarith
    | m+2 =>
      have w0 := ih m (by omega) d ht1
      have w1 := ih (m+1) (by omega) d ht1
      have w2 := ih m (by omega) (d-1) (one_le_pow₀ ht)
      have pos := show 0 ≤ 2*t^d*r^m by positivity
      have key := mul_le_mul_of_nonneg_left hs pos
      rw [cover,List.length_cons,List.length_append,List.length_append,
        List.length_map,List.length_map]
      by_cases h : d=0
      · rw [ite_eq_left h]
        simp only [List.length_nil,Nat.add_zero,Nat.cast_add,Nat.cast_one]
        have w := mul_le_mul_of_nonneg_right (add_le_add w0 w1) ht'.le
        rw [pow_succ r m] at w
        rw [pow_add]
        apply le_of_mul_le_mul_right _ ht'
        linarith
      · rw [ite_eq_right h,List.length_map]
        simp only [Nat.cast_add,Nat.cast_one]
        have w := mul_le_mul_of_nonneg_right (add_le_add (add_le_add w0 w1) w2) ht'.le
        have a : t^(d-1) * t = t^d := by rw [← pow_succ,show d-1+1=d by omega]
        have b := congrArg (fun z : ℝ => 2*z*r^m) a
        rw [pow_succ r m] at w
        rw [pow_add]
        apply le_of_mul_le_mul_right _ ht'
        linarith

theorem translated_count {r t : ℝ} (hr : 3/2 ≤ r) (ht : 1 ≤ t)
    (hs : t * (r+1) + 1 ≤ t * r^2)
    (y m d a : Nat) (l : List Nat) (hd : l.Nodup)
    (hi : ∀ x ∈ l, a ≤ x ∧ x < a + 2^m)
    (he : ∀ x ∈ l, Event m d y x) :
    (l.length : ℝ) + 1 ≤ 2*t^d*r^m := by
  let f := fun x : Nat => x % 2^m
  have hu : (l.map f).Nodup := by
    apply List.Nodup.map_on _ hd
    intro x hx z hz h
    obtain ⟨h1,h2⟩ := hi x hx
    obtain ⟨h3,h4⟩ := hi z hz
    have hh : x ≡ z [MOD 2^m] := h
    have q := (hh.sub_right h1 h3).eq_of_lt_of_lt (by omega) (by omega)
    omega
  have sub : l.map f ⊆ cover y m d := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    exact captured y m d x (he x hx)
  have h := hu.length_le_of_subset sub
  rw [List.length_map] at h
  have h' : (l.length : ℝ) ≤ (cover y m d).length := by exact_mod_cast h
  exact le_trans (add_le_add_left h' 1) (cover_size hr ht hs y m d)

#print axioms translated_count
end
end Erasure
