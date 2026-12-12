import Shift

/-!
The correction algorithm at arbitrary rational input A/B, entirely
in scaled integer arithmetic. A counter in {0,1,2,3} pays for the
occasional extra zero following a one.
-/
namespace TernaryLanding

def band (c : Nat) (A B : Int) : Prop :=
  c=0 ∨ (c=1 ∧ 16*A < 25*B) ∨ (c=2 ∧ 8*A < 11*B) ∨ (c=3 ∧ 4*A < 5*B)

def bracket (A B : Int) (w : List Bool) : Prop :=
  2^w.length*B ≤ 3^weight w*A-B*carry w ∧ 3^weight w*A-B*carry w < 2*(2^w.length*B)

theorem bracket_cons (b : Bool) (A B : Int) (w : List Bool)
    (h : bracket (3^b.toNat*A-b.toNat*B) (2*B) w) : bracket A B (b::w) := by
  unfold bracket at *
  rw [List.length_cons,weight,carry,Int.pow_add 3,Int.pow_succ 2,Int.mul_assoc]
  have eq : (3:Int)^weight w*3^b.toNat*A-B*(2*carry w+b.toNat*3^weight w)
      = 3^weight w*(3^b.toNat*A-b.toNat*B)-(2*B)*carry w := by grind
  rw [eq]; exact h

theorem bracket_zero (A B : Int) (w : List Bool)
    (h : bracket A (2*B) w) : bracket A B (false::w) :=
  bracket_cons false _ _ _ (by simpa)

theorem bracket_one (A B : Int) (w : List Bool)
    (h : bracket (3*A-B) (2*B) w) : bracket A B (true::w) :=
  bracket_cons true _ _ _ (by simpa)

theorem pack (t c : Nat) (A B : Int) (hlo : B ≤ A) (hhi : A < 2*B) (hs : band c A B) :
    ∃ w, weight w = t ∧ 4*w.length+c ≤ 5*t+3 ∧ bracket A B w := by
  induction t generalizing c A B with
  | zero =>
    refine ⟨[],rfl,?_,?_⟩
    · simp only [List.length_nil]; unfold band at hs; omega
    · simpa [bracket,weight,carry] using And.intro hlo hhi
  | succ t ih =>
    unfold band at hs
    by_cases ha : 3*A-B < 4*B
    · obtain ⟨w,hw,hc,hb⟩ := ih (c-1) (3*A-B) (2*B) (by omega) (by omega) (by unfold band;omega)
      exact ⟨true::w,by simp [weight,hw],by rw [List.length_cons];omega,bracket_one A B w hb⟩
    · obtain ⟨w,hw,hc,hb⟩ := ih 3 (3*A-B) (2*(2*B)) (by omega) (by omega) (by unfold band;omega)
      refine ⟨true::false::w,by simp [weight,hw],?_,bracket_one A B _ (bracket_zero _ _ _ hb)⟩
      rw [List.length_cons,List.length_cons]; omega

theorem prepare (t h : Nat) (A B : Int) (hp : 0 < B) (hlo : B ≤ A) (hhi : A < 2^h*B) :
    ∃ w, weight w = t ∧ 4*w.length ≤ 4*h+5*t+3 ∧ bracket A B w := by
  induction h generalizing B with
  | zero => rw [Int.pow_zero,Int.one_mul] at hhi;omega
  | succ h ih =>
    by_cases ha : A < 2*B
    · obtain ⟨w,hw,hc,hb⟩ := pack t 0 A B hlo ha (Or.inl rfl)
      exact ⟨w,hw,by omega,hb⟩
    · rw [Int.pow_succ,Int.mul_assoc] at hhi
      obtain ⟨w,hw,hc,hb⟩ := ih (2*B) (by omega) (by omega) hhi
      exact ⟨false::w,by simp [weight,hw],by rw [List.length_cons];omega,bracket_zero _ _ _ hb⟩

theorem finish (w : List Bool) (M : Nat) (n : Int) (hfit : w.length + 2 ≤ M) :
    ∃ v, weight v = 1 ∧ (carry v = 1 ∨ carry v = 2) ∧
      (w++v).length = M ∧ (2^M*n - carry (w++v))%3 ≠ 0 := by
  let d := M-w.length-2
  rcases choose_zeroes d n with h|h
  · let v := false :: true :: List.replicate d false
    have hlen : (w++v).length = M := by simp [v];unfold d;omega
    have hu := last_one_unit (w++[false]) d n h
    have eq : (w++[false])++(true::List.replicate d false) = w++v := by simp [v]
    dsimp only at hu
    rw [eq,hlen] at hu
    exact ⟨v,by simp [v,weight,zeroes],.inr (by simp [v,carry,weight,zeroes]),hlen,hu⟩
  · let v := true :: List.replicate (d+1) false
    have hlen : (w++v).length = M := by simp [v];unfold d;omega
    have hu := last_one_unit w (d+1) n h
    rw [←hlen] at *
    exact ⟨v,by simp [v,weight,zeroes],.inl (by simp [v,carry,zeroes]),rfl,hu⟩

/-- A fixed number of ones and a fixed total length suffice at every
integer denominator B. The approximation is one-sided and the terminal
unit condition holds for any prescribed target n. -/
theorem correction (t h M : Nat) (A B n : Int)
    (hp : 0 < B) (hlo : B ≤ A) (hhi : A < 2^h*B) (hm : 4*h+5*t+11 ≤ 4*M) :
    ∃ (j : Nat) (w : List Bool), 4*j ≤ 4*h+5*t+3 ∧ w.length=M ∧ weight w=t+1 ∧
      (2^M*n-carry w)%3 ≠ 0 ∧ 0 < 3^(t+1)*A-B*carry w ∧
      3^(t+1)*A-B*carry w < 6*(2^j*B) := by
  obtain ⟨w,hw,hj,hb⟩ := prepare t h A B hp hlo hhi
  obtain ⟨v,hv,hc,hl,hu⟩ := finish w M n (by omega)
  refine ⟨w.length,w++v,hj,hl,by rw [weight_append,hw,hv],hu,?_⟩
  unfold bracket at hb
  rw [hw] at hb
  rw [carry_append,hv,Int.pow_one,Int.pow_succ]
  have hpos : 0 < (2:Int)^w.length*B := Int.mul_pos (Int.pow_pos (by decide)) hp
  rcases hc with h|h <;> rw [h] <;> grind

#print axioms correction
end TernaryLanding
