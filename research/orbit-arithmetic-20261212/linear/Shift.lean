import Landing
import Drive

/-! Exact assembly of a common rational translation from a synchronizing
prefix and a correction word. There is no assumption on the sign of a
translated input in the finite algebra. -/
namespace TernaryLanding
open AffinePair

theorem unit_two (k : Nat) (x : Int) (hu : x%3≠0) : (2^k*x)%3≠0 := by
  induction k with
  | zero => simpa using hu
  | succ k ih => rw [Int.pow_succ,Int.mul_right_comm];omega

theorem unit_add (p : Nat) (x u : Int) (hp : 0 < p) (hu : u%3 ≠ 0) :
    (3^p*x+u)%3≠0 := by
  cases p with
  | zero => omega
  | succ p => rw [Int.pow_succ,Int.mul_right_comm];omega

theorem preserve_order (J P K : Nat) (r u : Int)
    (hK : K < J) (hr : OddAt r K) : OddAt (3^P*r+2^J*u) K := by
  obtain ⟨t,ht⟩ := hr
  obtain ⟨i,hi⟩ : ∃ i, J=K+(i+1) := ⟨J-K-1,by omega⟩
  have h3 : (3:Int)^P = 2*(3^P/2)+1 := by have := triple_odd P; omega
  refine ⟨3^P*t+3^P/2+2^i*u,?_⟩
  rw [hi,Int.pow_add,Int.pow_succ _ i,ht]
  grind

theorem weight_append (w v : List Bool) :
    weight (w++v) = weight w+weight v := by
  induction w with
  | nil => simp [weight]
  | cons b w ih => rw [List.cons_append,weight,weight,ih];omega

theorem carry_append (w v : List Bool) :
    carry (w++v) = 3^weight v*carry w + 2^w.length*carry v := by
  induction w with
  | nil => simp [carry]
  | cons b w ih =>
    rw [List.cons_append,carry,carry,ih,weight_append,Int.pow_add,List.length_cons,Int.pow_succ]
    grind

theorem zeroes (d : Nat) :
    weight (List.replicate d false) = 0 ∧ carry (List.replicate d false) = 0 := by
  induction d with
  | zero => exact ⟨rfl,rfl⟩
  | succ d ih => simp [List.replicate_succ,carry,weight,ih]

theorem last_one_unit (w : List Bool) (d : Nat) (n : Int)
    (h : (2^(d+1)*n-1)%3 ≠ 0) :
    let v := w ++ (true :: List.replicate d false)
    (2^v.length*n - carry v)%3 ≠ 0 := by
  dsimp only
  rw [carry_append,List.length_append,List.length_cons,List.length_replicate,Int.pow_add]
  simp only [carry,weight,(zeroes d).1,(zeroes d).2,Bool.toNat_true,Int.natCast_one,
    Int.pow_zero,Int.pow_one,Int.mul_one,Int.mul_zero,Int.zero_add,Nat.zero_add]
  rw [Int.mul_assoc]
  have h' := unit_two w.length _ h
  rw [Int.mul_sub,Int.mul_one] at h'
  omega

theorem choose_zeroes (d : Nat) (n : Int) :
    (2^(d+1)*n-1)%3 ≠ 0 ∨ (2^(d+2)*n-1)%3 ≠ 0 := by
  rw [Int.pow_succ _ (d+1),Int.mul_right_comm _ 2 n]
  omega

def adjustment (r B n : Int) (J P : Nat) (w : List Bool) : Int :=
  3^P*r + 2^J*(2^w.length*n - carry w - 3^weight w*B)

/-- The common numerator is independent of the arm. The terminal word
determines the first integer target and the starting denominator. -/
theorem common_translation
    (J K Q P : Nat) (r B n : Int) (w : List Bool)
    (hp : J ≤ P) (hp' : P = Q+weight w)
    (hK : K < J) (hr : OddAt r K) (hw : 0 < weight w) (hn : 0 < n)
    (hu : (2^w.length*n-carry w)%3 ≠ 0) :
    let q := adjustment r B n J P w
    q%3 ≠ 0 ∧ OddAt q K ∧
      ∀ h : Int, run (h+r) J = B → odds (h+r) J = Q →
        let s := (3^P*h+q,P)
        trace s K = trace (h,0) K ∧
        trace s (J+w.length) = trace (h+r,0) J ++ w.map Bool.toNat ∧
        orbit s J = (2^w.length*n - carry w,weight w) ∧
        orbit s (J+w.length) = (n,0) ∧ First s (J+w.length) n := by
  let y := 2^w.length*n - carry w
  let u := y - 3^weight w*B
  have hu' : u%3 ≠ 0 := by
    have := unit_add (weight w) (-B) y hw hu
    rw [Int.mul_neg] at this
    unfold u;omega
  have h2 := unit_two J u hu'
  have eq : y + carry w = 2^w.length*n := by unfold y;omega
  have hval := preserve_order J P K r u hK hr
  refine ⟨unit_add P r _ (by omega) h2,hval,?_⟩
  intro h he ho
  dsimp only
  have hq : adjustment r B n J P w = 3^P*r+2^J*u := rfl
  have htr : trace (3^P*h+adjustment r B n J P w,P) K = trace (h,0) K := by
    obtain ⟨a,ha⟩ := hval
    rw [hq,ha]
    exact (shadow _ _ _ _ (by omega)).2
  refine ⟨htr,?_⟩
  rw [hq,←Int.add_assoc,←Int.mul_add]
  have hend : (3^(P-odds (h+r) J)*run (h+r) J+u,P-odds (h+r) J) = (y,weight w) := by
    rw [he,ho,show P-Q=weight w by omega]
    unfold u; simp;omega
  have ht := shadow J P (h+r) u hp
  rw [hend] at ht
  have hc := inv_word w n y eq
  refine ⟨?_,ht.1,?_,?_⟩
  · rw [trace_add,ht.2,ht.1,hc.2]
  · rw [orbit_add,ht.1,hc.1]
  · apply shadow_first _ _ _ _ _ _ hp (unit_add P (h+r) _ (by omega) h2)
    rw [hend]
    exact inv_first w n y hn eq (fun _ => hu)

#print axioms common_translation
end TernaryLanding
