import Std

/-! Signed finite arithmetic used in TRIT_RESIDUES.md.
A state m/q is represented by its numerator. The denominator q is
fixed during each iteration. We keep signed integer numerators to
include all translates in the Fourier identity. -/
namespace TritResidues

def next (q m : Int) : Int :=
  if m % 2 = 0 then m / 2 else (3*m+q)/2

def score (_q m : Int) : Nat :=
  if m % 2 = 0 then 0 else 1

def count (q : Int) : Nat → Int → Nat
  | 0, _ => 0
  | t+1, m => count q t (next q m) + score q m

def state (q : Int) : Nat → Int → Int
  | 0, m => m
  | t+1, m => state q t (next q m)

theorem same_bit (a m h : Int) (ha : a % 2 = 1) :
    (a*m + 2*h)%2 = m%2 := by
  rw [Int.add_emod,Int.mul_emod a,ha]
  have : 2*h % 2 = 0 := by omega
  rw [this]
  simp

theorem one_step (a q m h : Int) (ha : a % 2 = 1) (hq : q % 2 = 1) :
    next (a*q) (a*m+2*h) = a * next q m + 3 ^ score q m * h := by
  unfold next score
  rw [same_bit a m h ha]
  split
  next he =>
    simp only [Int.pow_zero,Int.one_mul]
    have hh : m = 2*(m/2) := by omega
    have h' : a*m+2*h = 2*(a*(m/2)+h) := by
      rw [hh] at *
      grind
    omega
  next ho =>
    simp only [Int.pow_one]
    have hh : 3*m+q = 2*((3*m+q)/2) := by omega
    have h' : 3*(a*m+2*h)+a*q = 2*(a*((3*m+q)/2)+3*h) := by
      calc
        _ = a*(3*m+q)+6*h := by grind
        _ = _ := by rw [hh]; grind
    omega

/-- Lift by a multiple of a full binary period while optionally
changing the common denominator by an odd factor. -/
theorem lift (t : Nat) (a q m h : Int) (ha : a % 2 = 1) (hq : q % 2 = 1) :
    count (a*q) t (a*m+2^t*h) = count q t m ∧
    state (a*q) t (a*m+2^t*h) = a*state q t m + 3 ^ count q t m * h := by
  induction t generalizing m h with
  | zero => simp [count,state]
  | succ t ih =>
    rw [Int.pow_succ' 2,Int.mul_assoc 2,count,count,state,state]
    rw [one_step a q m (2^t*h) ha hq]
    have hs : score (a*q) (a*m+2*(2^t*h)) = score q m := by
      unfold score
      rw [same_bit a m (2^t*h) ha]
    rw [hs]
    have hm : 3 ^ score q m * (2 ^ t * h) = 2 ^ t * (3 ^ score q m * h) := by
      ac_rfl
    rw [hm]
    obtain ⟨hc,hy⟩ := ih (next q m) (3 ^ score q m * h)
    rw [hc,hy,Int.pow_add,Int.mul_assoc]
    exact ⟨rfl,rfl⟩

def fused (q : Int) (t : Nat) (m n : Int) : Prop :=
  count q t m = count q t n ∧ state q t m = state q t n

/-- Fusion at date t is a test on exactly the first t input bits. -/
theorem fused_period (t : Nat) (q m n h : Int) (hq : q % 2 = 1) :
    fused q t (m+2^t*h) (n+2^t*h) ↔ fused q t m n := by
  have hm := lift t 1 q m h (by decide) hq
  have hn := lift t 1 q n h (by decide) hq
  simp only [Int.one_mul] at hm hn
  unfold fused
  rw [hm.1, hn.1, hm.2, hn.2]
  constructor <;> rintro ⟨hc,hy⟩
  · rw [hc] at hy
    exact ⟨hc,by omega⟩
  · exact ⟨hc,by rw [hc,hy]⟩

theorem split_count (q : Int) (t u : Nat) (m : Int) :
    count q (t+u) m = count q u (state q t m) + count q t m := by
  induction t generalizing m with
  | zero => simp [count,state]
  | succ t ih => rw [Nat.succ_add,count,state,count,ih,Nat.add_assoc]

/-- After fusion each bounded or unbounded observation of a later
grade has pointwise zero difference. -/
theorem mask_cancel {α : Type} (q : Int) (t u : Nat) (m n : Int)
    (f : Nat → α) (hf : fused q t m n) :
    f (count q (t+u) m) = f (count q (t+u) n) := by
  rw [split_count,split_count q t u n,hf.1,hf.2]

#print axioms TritResidues.one_step
#print axioms TritResidues.lift
#print axioms TritResidues.fused_period
#print axioms TritResidues.mask_cancel

end TritResidues
